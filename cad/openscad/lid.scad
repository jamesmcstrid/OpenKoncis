// =====================================================================
// OpenKoncis - Lock i två halvor, propp och flottörhållare
//
// Lockskivan vilar på formens fläns och styrs av en kant som går
// ner i öppningen. Halvorna möts i en sned överlappsfog: vänster halva
// har en kil som går in under höger halva, så inget ljus kommer
// igenom skarven. Lägg vänster halva först, sedan höger.
//
// Med lid_skirt = true får locket en sarg som hänger ner runt formen
// och döljer den. Sargen går utanför stolpfötternas stödvingar och
// slutar strax över bänkskivan. Stolpfotens rör sticker ut genom ett
// urtag i varje kortsida. Urtaget är öppet utåt, så lockhalvan kan
// lyftas rakt upp och sedan dras in mot mitten.
//
// Påfyllningshålet och flottörhålet är lika stora. Proppen och
// flottörhållaren är lösa delar som ställs i hålen.
//
// Utskrift: lockhalvorna skrivs med översidan mot skrivbordet (så som
// de visas här). Proppen och flottörhållaren visas också i sitt
// utskriftsläge. Inget stöd.
// =====================================================================

include <config.scad>

/* [Del] */
// Vilken del som visas
lid_part = "both"; // [left:Vänster lockhalva, right:Höger lockhalva, plug:Påfyllningspropp, float_cup:Flottörhållare, both:Hela locket (förhandsvisning)]

/* [Hidden] */
// Ribbornas djup under skivan är samma som styrkantens
lid_rib_depth = lid_lip_depth;
// Hur långt kilen i skarven når in under höger halva
seam_reach = lid_t - seam_step + lid_rib_depth - 1;
// Fogbandets bredd på vardera sidan om kilen
seam_band = 4;

// Kontroller av att hålen får plats. Avståndet mellan två hål
// räknas kant till kant.
function hole_gap(p, q, dp, dq) = norm([p[0] - q[0], p[1] - q[1]]) - dp/2 - dq/2;
aux_points = [fill_xy, float_xy];
min_pot_aux_gap = min([for (p = pot_positions, a = aux_points) hole_gap(p, a, pot_hole_d, aux_hole_d)]);
min_rim_gap = min([for (p = pot_positions, a = aux_points) hole_gap(p, a, pot_rim_d, aux_rim_d)]);
lip_inner_l = pan_opening_l/2 - lid_lip_clearance - lid_lip_wall;
lip_inner_w = pan_opening_w/2 - lid_lip_clearance - lid_lip_wall;
// Luft runt stolpfotens tunga där den går ut under sargen
skirt_tongue_margin = 2;

// Minsta spalt mellan sargens insida och formens kant i hörnen. Formens
// hörnradie är en uppskattning, därför räknar kontrollen med halva radien.
function skirt_corner_gap() =
    let(r_i = skirt_corner_r - skirt_wall,
        r_p = (pan_opening_r + rim_overhang)/2,
        cx = skirt_inner_half_l - r_i, cy = skirt_inner_half_w - r_i,
        px = pan_body_l/2 - r_p, py = pan_body_w/2 - r_p)
    (px <= cx || py <= cy)
        ? min(skirt_inner_half_l - pan_body_l/2, skirt_inner_half_w - pan_body_w/2)
        : r_i - r_p - norm([px - cx, py - cy]);

module lid_checks() {
    assert(pot_px >= pot_hole_d + 3 || pot_columns == 1, "Krukhålen går ihop på längden. Minska pot_hole_d eller pot_columns.");
    assert(pot_py >= pot_hole_d + 3 || pot_rows == 1, "Krukhålen går ihop på bredden. Minska pot_hole_d eller pot_rows.");
    assert((pot_columns - 1)/2*pot_px + pot_hole_d/2 + 2 <= lip_inner_l, "Krukhålen når ut i lockets styrkant på längden.");
    assert((pot_rows - 1)/2*pot_py + pot_hole_d/2 + 2 <= lip_inner_w, "Krukhålen når ut i lockets styrkant på bredden.");
    assert(min_pot_aux_gap >= 3, "Påfyllnings- eller flottörhålet ligger för nära ett krukhål.");
    for (a = aux_points) {
        assert(abs(a[0]) - aux_hole_d/2 >= seam_reach + 2, "Påfyllnings- eller flottörhålet ligger på skarven. Flytta det i sidled.");
        assert(abs(a[0]) + aux_hole_d/2 + 2 <= lip_inner_l && abs(a[1]) + aux_hole_d/2 + 2 <= lip_inner_w,
               "Påfyllnings- eller flottörhålet ligger utanför locket.");
    }
    assert(float_end_clearance > 0,
           str("Flottörbrytaren tar i formens botten (", float_end_clearance,
               " mm). Sätt float_drop till ett negativt värde för att höja den."));
    assert(aux_body_d - 2*aux_wall >= float_body_d + 2 || float_drop >= 0,
           "Flottören får inte plats i den upphöjda hållaren. Öka aux_hole_d.");
    if (lid_skirt) {
        assert(skirt_floor_gap >= 0.5 && skirt_h > lid_lip_depth + 5,
               "Sargen ska sluta minst 0,5 mm över bänkskivan. Ändra skirt_floor_gap.");
        assert(skirt_corner_r >= skirt_wall + 2, "skirt_corner_r är för liten för sargens godstjocklek.");
        assert(skirt_corner_gap() >= 0.5,
               "Sargens hörn är för runda och tar i formens hörn. Minska skirt_corner_r.");
        assert(tongue_w/2 + skirt_tongue_margin <= skirt_outer_w/2 - skirt_corner_r,
               "Stolpfotens tunga når ut i sargens hörn. Minska tongue_w eller skirt_corner_r.");
        echo(str("Lock med sarg: ", skirt_outer_l, " x ", skirt_outer_w, " mm utvändigt. Största halvan är ",
                 skirt_outer_l/2 + seam_reach, " x ", skirt_outer_w, " x ", lid_t + skirt_h,
                 " mm i utskriftsläge. Sargen slutar ", skirt_floor_gap, " mm över bänkskivan."));
    }
    if (min_rim_gap < 0)
        echo(str("OBS: kragen på propp eller flottörhållare överlappar en krukkrage med ",
                 -min_rim_gap, " mm. Minska pot_rim_w eller flytta hålen."));
    if (float_end_clearance < 2)
        echo(str("VARNING: flottörbrytarens underkant hamnar bara ", float_end_clearance,
                 " mm över formens botten. Mät brytaren och formen, eller höj den med negativt float_drop."));
    echo(str("Flottör: underkant ", float_end_clearance, " mm över formens botten, larm vid ungefär ",
             float_alarm_level, " mm vatten (uppskattning)."));
    echo(str("Krukor: botten ", pan_inner_depth + lid_t - pot_depth,
             " mm över formens botten."));
}

// Lockets ytterkontur och styrkantens kontur
module lid_outline() {
    rounded_rect(pan_opening_l + 2*lid_rim_overlap, pan_opening_w + 2*lid_rim_overlap,
                 pan_opening_r + lid_rim_overlap);
}
module lid_lip_outline() {
    rounded_rect(pan_opening_l - 2*lid_lip_clearance, pan_opening_w - 2*lid_lip_clearance,
                 pan_opening_r - lid_lip_clearance);
}

// Lockskivans ytterkontur. Med sarg når skivan ut till sargens utsida.
module lid_deck_outline() {
    if (lid_skirt) rounded_rect(skirt_outer_l, skirt_outer_w, skirt_corner_r);
    else lid_outline();
}

// Lockskivan. Med sarg är överkanten fasad runt om.
module lid_deck() {
    c = lid_skirt ? hole_chamfer : 0;
    if (c > 0) {
        linear_extrude(lid_t - c) lid_deck_outline();
        hull() {
            translate([0, 0, lid_t - c - eps]) linear_extrude(eps) lid_deck_outline();
            translate([0, 0, lid_t - eps]) linear_extrude(eps) offset(delta = -c) lid_deck_outline();
        }
    } else linear_extrude(lid_t) lid_deck_outline();
}

// Urtag i lockskiva och sarg för stolpfötternas rör och grepp. Urtaget
// börjar strax innanför formens ytterkant och är öppet utåt.
module lid_post_notches() {
    x_in = pan_body_l/2 + rim_edge_clearance - skirt_notch_clearance;
    len = skirt_outer_l/2 + 1 - x_in;
    for (s = [-1, 1])
        translate([s > 0 ? x_in : -x_in - len, -skirt_notch_w/2, -skirt_h - 1])
            cube([len, skirt_notch_w, skirt_h + lid_t + 2]);
}

// Halva sargen: side = -1 ger allt till vänster om x0, side = 1 allt till höger
module skirt_half_space(side, x0) {
    len = skirt_outer_l/2 + 1;
    translate([side > 0 ? x0 : x0 - len, -skirt_outer_w/2 - 1, -skirt_h - 1])
        cube([len, skirt_outer_w + 2, skirt_h + 2]);
}

// Sargen: en vägg som hänger ner från lockskivans ytterkant
module lid_skirt_wall() {
    // Underkanten lyfts över stolpfötternas tungor
    tongue_cut_h = tongue_t + 1 - skirt_floor_gap;
    difference() {
        // convexity behövs för att förhandsvisningen ska rita väggen rätt
        translate([0, 0, -skirt_h])
            linear_extrude(skirt_h + eps, convexity = 6) difference() {
                lid_deck_outline();
                offset(delta = -skirt_wall) lid_deck_outline();
            }
        lid_post_notches();
        if (tongue_cut_h > 0)
            for (s = [-1, 1])
                translate([s > 0 ? skirt_inner_half_l - 1 : -skirt_inner_half_l - skirt_wall - 1,
                           -tongue_w/2 - skirt_tongue_margin, -skirt_h - 1])
                    cube([skirt_wall + 2, tongue_w + 2*skirt_tongue_margin, tongue_cut_h + 1]);
    }
}

// Området som hör till vänster halva, sett från sidan (XZ). Uppifrån:
// rakt ner, sedan 45 grader snett in under höger halva. Kilen kan
// skrivas ut utan stöd eftersom locket skrivs upp och ner.
module seam_left_region(shift = 0) {
    z0 = lid_t - seam_step;
    extrude_y(big) polygon([
        [-big, lid_t + 1],
        [shift, lid_t + 1],
        [shift, z0],
        [shift + seam_reach, z0 - seam_reach],
        [shift + seam_reach, -big],
        [-big, -big]
    ]);
}

// Hela locket utan hål och utan delning. z = 0 är skivans undersida
// (flänsens översida), skivans översida ligger på z = lid_t.
module lid_solid() {
    // Skiva
    lid_deck();
    // Styrkant ner i formen
    translate([0, 0, -lid_lip_depth])
        linear_extrude(lid_lip_depth + eps) difference() {
            lid_lip_outline();
            offset(delta = -lid_lip_wall) lid_lip_outline();
        }
    // Ribbor och fogband på undersidan, innanför styrkanten
    intersection() {
        translate([0, 0, -lid_rib_depth])
            linear_extrude(lid_rib_depth + eps) lid_lip_outline();
        union() {
            // Fogband på båda sidor om skarven
            translate([-seam_band, -big/2, -lid_rib_depth])
                cube([seam_reach + fit_clearance + 2*seam_band, big, lid_rib_depth + eps]);
            // Ring runt varje krukhål
            for (p = pot_positions)
                translate([p[0], p[1], -lid_rib_depth])
                    cylinder(d = pot_hole_d + 2*lid_lip_wall, h = lid_rib_depth + eps);
            // Ring runt påfyllnings- och flottörhålet
            for (a = aux_points)
                translate([a[0], a[1], -lid_rib_depth])
                    cylinder(d = aux_hole_d + 2*lid_lip_wall, h = lid_rib_depth + eps);
            // Ribba på längden genom påfyllnings- och flottörhålet
            if (aux_auto)
                translate([-big/2, aux_auto_y - lid_lip_wall/2, -lid_rib_depth])
                    cube([big, lid_lip_wall, lid_rib_depth + eps]);
            // Ribbor på tvären mellan krukkolumnerna
            if (pot_columns > 1)
                for (i = [0:pot_columns - 2]) {
                    x = (i - (pot_columns - 2)/2)*pot_px;
                    if (abs(x) > seam_reach + 2*seam_band)
                        translate([x - lid_lip_wall/2, -big/2, -lid_rib_depth])
                            cube([lid_lip_wall, big, lid_rib_depth + eps]);
                }
        }
    }
}

// Alla hål genom locket. Överkanten fasas, det ger krukans krage
// en sned yta att sitta mot.
module lid_holes() {
    module hole(d) {
        translate([0, 0, -lid_rib_depth - 1]) cylinder(d = d, h = lid_rib_depth + lid_t + 2);
        translate([0, 0, lid_t - hole_chamfer])
            cylinder(d1 = d, d2 = d + 2*hole_chamfer + 2*eps, h = hole_chamfer + eps);
    }
    for (p = pot_positions) translate([p[0], p[1], 0]) hole(pot_hole_d);
    for (a = aux_points) translate([a[0], a[1], 0]) hole(aux_hole_d);
}

// Vänster och höger halva i bruksläge. Sargen delas rakt av vid
// skarven, i linje med skarven på lockets översida.
module lid_left() {
    intersection() {
        difference() {
            lid_solid();
            lid_holes();
            if (lid_skirt) lid_post_notches();
        }
        seam_left_region(0);
    }
    if (lid_skirt)
        intersection() {
            lid_skirt_wall();
            skirt_half_space(-1, 0);
        }
}
module lid_right() {
    difference() {
        lid_solid();
        lid_holes();
        if (lid_skirt) lid_post_notches();
        seam_left_region(fit_clearance);
    }
    if (lid_skirt)
        intersection() {
            lid_skirt_wall();
            skirt_half_space(1, fit_clearance);
        }
}

// Påfyllningspropp: en grund kopp med utvikt krage. Lyft den i kragen.
module fill_plug() {
    z_top = lid_t + plug_drop;   // lockets översida räknat från proppens botten
    z_flare = z_top - (aux_hole_d + 2*hole_chamfer - aux_body_d)/2;
    flared_cup(aux_body_d, aux_body_d, aux_rim_d, z_flare, aux_wall, aux_wall);
}

// Flottörhållare. Brytarens gängade hals sitter i hålet i botten, med
// muttern på ovansidan (torra sidan).
//   float_drop >= 0: kopp som sänker brytaren, skrivs ut stående
//   float_drop < 0:  upphöjd hållare (hatt), skrivs ut med taket nedåt
// Modulen ritar hållaren i utskriftsläge.
module float_cup() {
    floor_t = 2.4;
    if (float_drop >= 0) {
        z_top = lid_t + float_drop;
        z_flare = max(floor_t - 0.4, z_top - (aux_hole_d + 2*hole_chamfer - aux_body_d)/2);
        difference() {
            flared_cup(aux_body_d, aux_body_d, aux_rim_d, z_flare, aux_wall, floor_t);
            translate([0, 0, -1]) cylinder(d = float_hole_d, h = floor_t + 2);
        }
    } else {
        rise = -float_drop;                 // monteringsytans höjd över lockets undersida
        shoulder = max(1.2, rise + floor_t - lid_t);  // den breda delens höjd, ovanför locket
        total = shoulder + lid_t + lid_rib_depth - 1;
        difference() {
            union() {
                cylinder(d = aux_rim_d, h = shoulder);
                cylinder(d = aux_body_d, h = total);
            }
            translate([0, 0, floor_t]) cylinder(d = aux_body_d - 2*aux_wall, h = total);
            translate([0, 0, -1]) cylinder(d = float_hole_d, h = floor_t + 2);
        }
    }
}

// Höjd från lockets undersida till flottörhållarens botten i bruksläge,
// används av sammanställningen
function float_cup_z() = float_drop >= 0 ? -float_drop : lid_t + max(1.2, -float_drop + 2.4 - lid_t);

// Vänd en lockhalva till utskriftsläge: översidan mot skrivbordet
module lid_print_orientation() {
    translate([0, 0, lid_t]) rotate([180, 0, 0]) children();
}

if (is_main_part) {
    lid_checks();
    if (lid_part == "left") lid_print_orientation() lid_left();
    else if (lid_part == "right") lid_print_orientation() lid_right();
    else if (lid_part == "plug") fill_plug();
    else if (lid_part == "float_cup") float_cup();
    else {
        color("gainsboro") lid_left();
        color("silver") lid_right();
    }
}
