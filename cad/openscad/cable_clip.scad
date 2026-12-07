// =====================================================================
// OpenKoncis - Kabelklämma (valfri, skriv ut 3 till 4 st)
//
// Knäpps fast på rundstaven och håller lampkabeln längs staven.
//
// Utskrift: liggande, precis som den visas. Inget stöd.
// =====================================================================

include <config.scad>

module cable_clip() {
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

if (is_main_part) cable_clip();
