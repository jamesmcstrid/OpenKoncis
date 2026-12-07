#!/usr/bin/env bash
# =====================================================================
# OpenKoncis - skapar alla STL-filer och förhandsbilder på nytt
#
# Användning:
#   ./export.sh                 alla STL-filer och bilder
#   ./export.sh stl             bara STL-filerna
#   ./export.sh png             bara bilderna
#   OPENSCAD=/sökväg/till/openscad ./export.sh
#
# Skriptet läser måtten från openscad/config.scad. Ändra där först.
# Det avbryts om OpenSCAD ger en varning eller ett fel.
# På macOS ligger programmet i
#   /Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD
# =====================================================================
set -eu
cd "$(dirname "$0")"

OPENSCAD="${OPENSCAD:-openscad}"
if ! command -v "$OPENSCAD" >/dev/null 2>&1; then
    echo "Hittar inte OpenSCAD. Lägg det i PATH eller ange OPENSCAD=/sökväg/till/openscad." >&2
    exit 1
fi

WHAT="${1:-all}"
SRC=openscad
STL=stl
IMG=img
mkdir -p "$STL" "$IMG"

# Nyare OpenSCAD har den snabba beräkningsmotorn Manifold. Den gamla
# versionen 2021.01 saknar flaggan och klarar sig utan.
BACKEND=""
if "$OPENSCAD" --help 2>&1 | grep -q -- "--backend"; then
    BACKEND="--backend=manifold"
fi

# Lampan byggs på två sätt. Med gardinskena som stolpe: lampskena med
# glidfästen och skal. Med rundstav: lampfästen med bländskydd.
POST_TYPE=$(sed -n 's/^post_type = "\([a-z]*\)".*/\1/p' "$SRC/config.scad")

# Kör OpenSCAD och avbryt vid varning eller fel
run() {
    local out
    if ! out=$("$OPENSCAD" $BACKEND "$@" 2>&1); then
        echo "$out" >&2
        echo "FEL: OpenSCAD avbröt." >&2
        exit 1
    fi
    if echo "$out" | grep -qE "WARNING|ERROR"; then
        echo "$out" | grep -E "WARNING|ERROR" >&2
        echo "FEL: OpenSCAD gav varningar." >&2
        exit 1
    fi
}

# stl <namn> <fil> [extra argument]
stl() {
    local name="$1" file="$2"
    shift 2
    echo "STL  $STL/$name.stl"
    run -o "$STL/$name.stl" "$@" "$SRC/$file"
}

# png <namn> <fil> <kameravinklar rx,ry,rz> [extra argument]
png() {
    local name="$1" file="$2" rot="$3"
    shift 3
    echo "PNG  $IMG/$name.png"
    run -o "$IMG/$name.png" --render --imgsize=1100,800 --colorscheme=Tomorrow \
        --camera="0,0,0,$rot,300" --viewall --autocenter --projection=p "$@" "$SRC/$file"
}

if [ "$WHAT" = "all" ] || [ "$WHAT" = "stl" ]; then
    stl fit_test            fit_test.scad
    stl fit_post_ring       fit_test.scad -D 'fit_part="post"'
    stl fit_rim_gauge       fit_test.scad -D 'fit_part="gauge"'
    stl post_mount          post_mount.scad
    if [ "$POST_TYPE" = "rail" ]; then
        stl lamp_slider     lamp_slider.scad
        stl lamp_shell      lamp_shell.scad
    else
        stl lamp_bracket    lamp_bracket.scad
    fi
    stl lid_left            lid.scad -D 'lid_part="left"'
    stl lid_right           lid.scad -D 'lid_part="right"'
    stl fill_plug           lid.scad -D 'lid_part="plug"'
    stl float_cup           lid.scad -D 'lid_part="float_cup"'
    stl insert_trough       insert.scad -D 'insert_part="trough"'
    stl insert_round        insert.scad -D 'insert_part="round"'
    stl post_collar         post_collar.scad
    stl electronics_box     electronics_box.scad -D 'box_part="tray"'
    stl electronics_box_lid electronics_box.scad -D 'box_part="lid"'
    stl cable_clip          cable_clip.scad
fi

if [ "$WHAT" = "all" ] || [ "$WHAT" = "png" ]; then
    png fit_test        fit_test.scad        40,0,15
    png post_mount      post_mount.scad      62,0,215
    if [ "$POST_TYPE" = "rail" ]; then
        png lamp_slider lamp_slider.scad     62,0,215
        png lamp_shell  lamp_shell.scad      28,0,12
    else
        png lamp_bracket lamp_bracket.scad   55,0,25
    fi
    png lid             lid.scad             40,0,20   -D 'lid_part="both"'
    png lid_left        lid.scad             45,0,30   -D 'lid_part="left"'
    png lid_right       lid.scad             45,0,30   -D 'lid_part="right"'
    png fill_plug       lid.scad             60,0,25   -D 'lid_part="plug"'
    png float_cup       lid.scad             55,0,25   -D 'lid_part="float_cup"'
    png insert_trough   insert.scad          50,0,25   -D 'insert_part="trough"'
    png insert_round    insert.scad          50,0,25   -D 'insert_part="round"'
    png post_collar     post_collar.scad     62,0,215
    png electronics_box electronics_box.scad 50,0,205  -D 'box_part="both"'
    png cable_clip      cable_clip.scad      45,0,25

    # Sammanställningen ritas i förhandsvisningsläge för att få färger
    echo "PNG  $IMG/assembly.png"
    run -o "$IMG/assembly.png" --imgsize=1400,1000 --colorscheme=Tomorrow \
        --camera=0,0,170,68,0,28,1350 --projection=p "$SRC/assembly.scad"
    if [ "$POST_TYPE" = "rail" ]; then
        echo "PNG  $IMG/lamp_detail.png"
        run -o "$IMG/lamp_detail.png" --imgsize=1400,900 --colorscheme=Tomorrow \
            --camera=92,0,322,58,0,38,430 --projection=p -D lamp_detail=true "$SRC/assembly.scad"
    fi
    echo "PNG  $IMG/assembly_section.png"
    run -o "$IMG/assembly_section.png" --imgsize=1500,700 --colorscheme=Tomorrow \
        --camera=0,0,45,90,0,0,520 --projection=o \
        -D cutaway=true -D water_level=30 -D show_box=false -D show_lamp=false "$SRC/assembly.scad"
fi

echo "Klart."
