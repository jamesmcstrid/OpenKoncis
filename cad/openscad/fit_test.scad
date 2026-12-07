// =====================================================================
// OpenKoncis - Provbit (skriv ut den här först)
//
// Tre små bitar som provar de osäkra passningarna innan du skriver ut
// de stora delarna. Se "Provpassning" i cad/README.md.
//
//   1. Kantmall: stolpfotens profil som en tunn skiva. Provar höjden,
//      greppet om formens kant och att det går fritt från handtaget.
//   2. Stolpring: provar hålet för stolpen (gardinskena eller rundstav).
//   3. Lockhörn: provar lockets hörnradie och styrkant mot formen.
//
// Utskrift: precis som den visas. Inget stöd.
// =====================================================================

include <config.scad>
include <post_mount.scad>
include <lid.scad>

/* [Del] */
// Vilken provbit som visas
fit_part = "all"; // [all:Alla tre, gauge:Kantmall, post:Stolpring, corner:Lockhörn]

/* [Hidden] */
is_main_part = false;
fit_gauge_t = 3;
// Pelarens bredd i kantmallen. Bred nog för att fästa mot skrivbordet.
fit_gauge_pillar = 12;

// 1. Kantmall. Ligger platt på skrivbordet, används stående: tungan
// in under formen mitt på kortsidan, läppen in under kantens ombockning.
module fit_rim_gauge() {
    x_rim = -post_offset;
    x_pan_bottom = x_rim - (pan_body_l/2 - pan_bottom_half_l);
    x_in = x_pan_bottom - 10;
    x_tube = -post_tube_hx;         // rörets yta mot formen
    x_back = x_tube + fit_gauge_pillar;
    grip_top = min(post_h, rim_top_z + 8);
    translate([-x_in, 0, 0]) linear_extrude(fit_gauge_t) {
        // Tunga
        translate([x_in, 0]) square([x_back - x_in, tongue_t]);
        // Pelare där röret kommer att stå
        translate([x_tube, 0]) square([x_back - x_tube, grip_top]);
        // Grepp mot formens kant
        post_grip_profile(x_back, grip_top);
    }
}

// 2. Stolpring med samma hål som stolpfoten och stolpkragen
module fit_post_ring() {
    linear_extrude(5) difference() {
        post_hole_2d(2);
        post_hole_2d();
    }
}

// 3. Lockhörn: ett hörn av lockets skiva och styrkant, ritat i
// utskriftsläge med översidan nedåt
module fit_lid_corner() {
    x0 = pan_opening_l/2 - pan_opening_r - 15;
    y0 = pan_opening_w/2 - pan_opening_r - 15;
    translate([-x0, pan_opening_w/2 + lid_rim_overlap, 0])
        lid_print_orientation()
            intersection() {
                union() {
                    linear_extrude(lid_t) difference() {
                        lid_outline();
                        offset(delta = -(lid_rim_overlap + lid_lip_clearance + lid_lip_wall + 2)) lid_outline();
                    }
                    translate([0, 0, -lid_lip_depth])
                        linear_extrude(lid_lip_depth + eps) difference() {
                            lid_lip_outline();
                            offset(delta = -lid_lip_wall) lid_lip_outline();
                        }
                }
                translate([x0, y0, -big/2]) cube([big, big, big]);
            }
}

gauge_w = 10 + fit_gauge_pillar + (pan_body_l/2 - pan_bottom_half_l) + max(handle_clearance, post_gap);
ring_c = [gauge_w + 8 + post_hx + 5, post_hy + 5];

if (fit_part == "gauge") fit_rim_gauge();
else if (fit_part == "post") fit_post_ring();
else if (fit_part == "corner") fit_lid_corner();
else {
    fit_rim_gauge();
    translate([ring_c[0], ring_c[1], 0]) fit_post_ring();
    translate([gauge_w + 8, 2*ring_c[1] + 14, 0]) fit_lid_corner();
}
