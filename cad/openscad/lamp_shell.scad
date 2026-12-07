// =====================================================================
// OpenKoncis - Skal över lampskenan (skriv ut 2 st, likadana)
//
// Skalet är en kåpa som läggs över lampskenan uppifrån, en halva från
// varje stolpe in till mitten. Det gör fyra saker:
//
//   Skymmer lysdioderna. Kanterna hänger ner förbi LED-remsorna, så
//   att man inte ser rakt in i dem från sidan.
//   Döljer skenan, glidfästena och remsornas lödpunkter.
//   Släpper ut värmen. Det är luft runt skenan, och den varma luften
//   går ut genom slitsarna i översidan.
//   Sitter kvar. Två par snäppfingrar griper in i lampskenans spår,
//   och en gaffel i ytteränden går runt stolpen.
//
// Inuti finns ribbor som vilar på skenans översida. Skalet lyfts av
// rakt uppåt.
//
// Halvan ritas i bruksläge: x går längs lampskenan från mitten (x = 0)
// ut mot stolpen, z = 0 är lampskenans undersida. Den andra halvan är
// samma del vriden ett halvt varv.
//
// Utskrift: upp och ner, med översidan mot skrivbordet (så som filen
// visar den). Inget stöd. Skriv ut i PETG, lampskenan blir varm.
// =====================================================================

include <config.scad>

/* [Hidden] */
// Största längd som ska rymmas på skrivbordet
shell_print_max = 180;
sh_x_post = post_center_x - rail_long/2;        // stolpens sida mot formen
sh_cav_z1 = shell_z1 - shell_top;               // hålrummets tak
sh_slot_hw = rail_short/2 + shell_post_clearance;
// Slitsar och ribbor ligger omväxlande längs skalet
sh_pitch = shell_vent_l + 10;
sh_vent_n = max(0, floor((sh_x_post - 12 - shell_vent_l/2)/sh_pitch));
sh_rib_t = 2;
sh_rib_x = [for (i = [0:2:sh_vent_n]) (i + 0.5)*sh_pitch];
sh_leg_x = [for (i = [1:2:sh_vent_n - 1]) (i + 0.5)*sh_pitch];
// Snäppfingrar
sh_leg_w = 8;
sh_leg_t = 1.2;
sh_leg_gap = 0.1;                               // spel mot lampskenans sida
// Klackens överkant ligger strax under den längsta läppens underkant
sh_lip_max = (rail_short - min(rail_slot_deep, rail_slot_shallow))/2;
sh_bump_top = rail_short - sh_lip_max - 0.3;
sh_leg_tip = sh_bump_top - 2*shell_snap - 1;

module shell_checks() {
    assert(post_is_rail, "Skalet passar bara gardinskenan. Med rundstav används lamp_bracket.scad.");
    assert(strip_count*strip_w <= rail_long, "LED-remsorna får inte plats bredvid varandra på lampskenan.");
    assert(shell_x_end <= shell_print_max, "Skalhalvan är längre än skrivbordet. Den måste delas i fler bitar.");
    assert(shell_z0 <= -slider_drop, "Skalets kanter täcker inte glidfästet. Öka shell_skirt.");
    assert(shell_air >= 2, "shell_air bör vara minst 2 mm, annars blir skenan för varm.");
    assert(shell_snap <= shell_air - sh_leg_t - sh_leg_gap - 0.3, "shell_snap är för stor, fingrarna kan inte fjädra ut.");
}

// Skalets kontur sett uppifrån, båda halvorna
module shell_plan(inset = 0) {
    rounded_rect(2*(shell_x_end - inset), shell_w - 2*inset, max(0.5, shell_corner_r - inset));
}

// Ytterformen med rundad överkant
module shell_outer() {
    h_arc = shell_edge_r*sin(45);
    translate([0, 0, shell_z0]) linear_extrude(shell_z1 - h_arc - shell_z0 + eps) shell_plan();
    n = 9;
    for (i = [0:n - 1]) {
        a0 = 45*i/n;
        a1 = 45*(i + 1)/n;
        d0 = shell_edge_r*(1 - cos(a0));
        d1 = shell_edge_r*(1 - cos(a1));
        hull() {
            translate([0, 0, shell_z1 - h_arc + shell_edge_r*sin(a0)]) linear_extrude(eps) shell_plan(d0);
            translate([0, 0, shell_z1 - h_arc + shell_edge_r*sin(a1) - eps]) linear_extrude(eps) shell_plan(d1);
        }
    }
}

// Ett snäppfinger på sidan mot positiv y, ritat i tvärsnitt
module shell_leg_2d() {
    yi = rail_long/2 + sh_leg_gap;
    yo = yi + sh_leg_t;
    polygon(concat(
        [[yo, sh_cav_z1 + eps], [yi, sh_cav_z1 + eps]],
        shell_snap > 0 ? [[yi, sh_bump_top], [yi - shell_snap, sh_bump_top - shell_snap],
                          [yi, sh_bump_top - 2*shell_snap]] : [],
        [[yi, sh_leg_tip + 0.4], [yi + 0.4, sh_leg_tip], [yo, sh_leg_tip]]));
}

// Hela skalet, båda halvorna i ett stycke
module shell_whole() {
    difference() {
        shell_outer();
        // Hålrum över lampskenan och glidfästena, fram till stolparna
        translate([-sh_x_post, -shell_inner_w/2, shell_z0 - 1])
            cube([2*sh_x_post, shell_inner_w, sh_cav_z1 - shell_z0 + 1]);
        for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0, 0]) {
            // Gaffel runt stolpen, öppen utåt
            translate([sh_x_post - 1, -sh_slot_hw, shell_z0 - 1])
                cube([big, 2*sh_slot_hw, shell_z1 - shell_z0 + 2]);
            // Gaffelns ben är ihåliga
            translate([0, 0, shell_z0 - 1]) linear_extrude(sh_cav_z1 - shell_z0 + 1) intersection() {
                shell_plan(shell_wall);
                for (t = [-1, 1]) translate([sh_x_post + shell_wall, t > 0 ? sh_slot_hw + shell_wall : -big])
                    square([big, big - sh_slot_hw - shell_wall]);
            }
            // Ventilationsslitsar
            if (shell_vent_w > 0 && sh_vent_n > 0) for (i = [1:sh_vent_n])
                translate([i*sh_pitch, 0, sh_cav_z1 - 1]) linear_extrude(shell_top + 2)
                    rounded_rect(shell_vent_l, shell_vent_w, shell_vent_w/2);
        }
    }
    for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0, 0]) {
        // Ribbor som vilar på lampskenans översida
        for (x = sh_rib_x)
            translate([x - sh_rib_t/2, -shell_inner_w/2 - eps, rail_short])
                cube([sh_rib_t, shell_inner_w + 2*eps, sh_cav_z1 - rail_short + eps]);
        // Snäppfingrar som griper in i lampskenans spår
        for (x = sh_leg_x, t = [-1, 1]) translate([x, 0, 0]) mirror([0, t < 0 ? 1 : 0, 0])
            rotate([90, 0, 90]) linear_extrude(sh_leg_w, center = true) shell_leg_2d();
    }
}

// En halva i bruksläge, från mitten ut mot stolpen vid positiv x
module lamp_shell() {
    intersection() {
        shell_whole();
        translate([shell_seam/2, -big/2, -big/2]) cube([big, big, big]);
    }
}

module shell_print_orientation() {
    translate([0, 0, shell_z1]) rotate([180, 0, 0]) children();
}

if (is_main_part) {
    shell_checks();
    shell_print_orientation() translate([-shell_x_end/2, 0, 0]) lamp_shell();
}
