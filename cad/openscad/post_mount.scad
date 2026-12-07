// =====================================================================
// OpenKoncis - Stolpfot (skriv ut 2 st)
//
// Håller en stolpe lodrätt utanför mitten av formens kortsida. Stolpen
// är en gardinskena i aluminium eller en rundstav, se post_type i
// config.scad. Skenan står med sitt långa mått mot formen.
// Tungan ligger under formen, så formens vikt håller foten på plats.
// Greppet upptill stöder mot formens kant, och läppen går in under
// kantens ombockning, ovanför handtagets gångjärnshylsa. Det nedfällda
// handtaget hänger innanför kanten och är inte i vägen.
//
// Utskrift: precis som den visas, tungan mot skrivbordet. Inget stöd.
// =====================================================================

include <config.scad>

// Greppets profil sett från sidan (XZ). Origo är stolpens mitt i
// bänkhöjd, negativ x pekar mot formen. Samma profil används av
// provbiten i fit_test.scad.
//   back_x  var profilen slutar bakåt (bort från formen)
//   top_z   profilens överkant
module post_grip_profile(back_x, top_z) {
    x_rim = -post_offset;                       // kantens ytterkant
    x_face = x_rim + rim_edge_clearance;        // greppets framsida
    x_lip = x_rim - hook_reach;                 // läppens spets
    z_lip_top = rim_top_z - rim_bead_d - fit_clearance;
    z_lip_bot = z_lip_top - hook_lip_t;
    // Undersidan lutar 45 grader ner mot röret och kan skrivas utan stöd
    z_back = z_lip_bot - (back_x - x_lip);
    intersection() {
        polygon([
            [x_lip, z_lip_bot],
            [x_lip, z_lip_top],
            [x_face, z_lip_top],
            [x_face, top_z],
            [back_x, top_z],
            [back_x, z_back]
        ]);
        translate([-big/2, 0]) square([big, big]);
    }
}

module post_mount() {
    x_rim = -post_offset;
    // Formens botten, ytterkant, sett från stolpen
    x_pan_bottom = x_rim - (pan_body_l/2 - pan_bottom_half_l);
    x_tongue_in = x_pan_bottom - tongue_under;
    x_tongue_out = post_tube_hx;
    grip_top = min(post_h, rim_top_z + 8);
    fin_base = tongue_w - 10;
    fin_knee = min(grip_top - 6, tongue_t + 42);

    // Läppen ska gå fri från formens vägg och från gångjärnshylsan
    z_lip_bot = rim_top_z - rim_bead_d - fit_clearance - hook_lip_t;
    sleeve_z = rim_top_z - handle_bracket_drop;
    sleeve_x = x_rim - handle_sleeve_inset - handle_sleeve_d/2;
    // Avstånd från hylsans mitt till läppens spets och till greppets sneda undersida
    d_tip = norm([x_rim - hook_reach - sleeve_x, z_lip_bot - sleeve_z]);
    d_slope = ((z_lip_bot + x_rim - hook_reach) - (sleeve_z + sleeve_x))/sqrt(2);
    assert(hook_reach <= rim_overhang - 2,
           "hook_reach är för lång, läppen tar i formens vägg. Minska hook_reach.");
    assert(min(d_tip, d_slope) >= handle_sleeve_d/2 + 1.5,
           "Greppets läpp tar i handtagets gångjärnshylsa. Minska hook_reach eller hook_lip_t.");

    difference() {
        union() {
            // Tunga under formen
            translate([(x_tongue_in + x_tongue_out)/2, 0, 0])
                linear_extrude(tongue_t)
                    rounded_rect(x_tongue_out - x_tongue_in, tongue_w, 8);
            // Rör för stolpen
            if (post_is_rail) linear_extrude(post_h) rounded_rect(2*post_tube_hx, 2*post_tube_hy, 3);
            else cylinder(r = post_tube_hx, h = post_h);
            // Grepp mot formens kant
            extrude_y(hook_w) post_grip_profile(fin_t/2, grip_top);
            // Stödvingar åt sidorna, så stolpen inte vickar i sidled
            extrude_x(fin_t) polygon([
                [-fin_base/2, tongue_t - eps],
                [fin_base/2, tongue_t - eps],
                [hook_w/2, fin_knee],
                [hook_w/2, grip_top],
                [-hook_w/2, grip_top],
                [-hook_w/2, fin_knee]
            ]);
        }
        // Hål för stolpen, med fasning upptill
        translate([0, 0, tongue_t]) linear_extrude(post_h) post_hole_2d();
        hull() {
            translate([0, 0, post_h - 1]) linear_extrude(eps) post_hole_2d();
            translate([0, 0, post_h]) linear_extrude(eps) post_hole_2d(1.2);
        }
        // Hål för buntband: lås foten mot handtagets bygel
        if (handle_tie_holes)
            for (s = [-1, 1], z = [tongue_t + 12, tongue_t + 26])
                translate([0, s*max(post_tube_hy + 3.5, hook_w/2 + 2.5), z])
                    cube([fin_t + 2, tie_slot_w + 0.6, tie_slot_l], center = true);
    }
}

if (is_main_part) {
    echo(str("Stolpfot: stolpens mitt hamnar ", post_center_x,
             " mm från formens mitt, stolparna står ", 2*post_center_x, " mm isär."));
    post_mount();
}
