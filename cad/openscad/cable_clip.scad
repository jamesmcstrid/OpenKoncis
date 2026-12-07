// =====================================================================
// OpenKoncis - Kabelklämma (valfri, skriv ut 3 till 4 st)
//
// Knäpps fast på stolpen och håller lampkabeln på plats.
//
//   Gardinskena: klämman är en bygel runt skenan. Lägg kabeln i
//   kanalen som pekar mot formen och tryck på klämman från samma håll,
//   så att den hela sidan täcker kanalen.
//   Rundstav: klämman har en egen liten ring för kabeln.
//
// Utskrift: liggande, precis som den visas. Inget stöd.
// =====================================================================

include <config.scad>

// Bygel runt gardinskenan. Den hela kortsidan ligger vid negativ x och
// täcker kanalen. Öppningen vid positiv x har två små hakar.
module cable_clip_rail() {
    wall = 1.6;
    hook = 1.6;                         // hur långt hakarna går in över skenans kant
    ix = rail_long + 0.3;               // invändigt, längs skenans långa mått
    iy = rail_short - 0.1;              // lite mindre än skenan, så den klämmer
    linear_extrude(clip_h) difference() {
        rounded_rect(ix + 2*wall, iy + 2*wall, 1.5);
        square([ix, iy], center = true);
        // Öppning mellan hakarna
        translate([ix/2 - 1, -(iy/2 - hook)]) square([wall + 2, iy - 2*hook]);
    }
}

// Klämma för rundstav med en ring för kabeln
module cable_clip_dowel() {
    wall = 1.8;
    r_in = (dowel_d - 0.2)/2;        // lite mindre än staven, så den klämmer
    r_out = r_in + wall;
    rc_in = (cable_d + 0.4)/2;
    rc_out = rc_in + 1.6;
    cx = -(r_out + rc_in);           // kabelringens mitt

    linear_extrude(clip_h) difference() {
        union() {
            circle(r = r_out);
            translate([cx, 0]) circle(r = rc_out);
        }
        circle(r = r_in);
        translate([cx, 0]) circle(r = rc_in);
        // Öppning mot rundstaven, 100 grader
        polygon([[0, 0], [2*r_out, 2*r_out*tan(50)], [2*r_out, -2*r_out*tan(50)]]);
        // Öppning där kabeln trycks in
        translate([cx - 2*rc_out, -0.35*cable_d]) square([2*rc_out, 0.7*cable_d]);
    }
}

module cable_clip() {
    if (post_is_rail) cable_clip_rail();
    else cable_clip_dowel();
}

if (is_main_part) cable_clip();
