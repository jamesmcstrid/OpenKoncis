// =====================================================================
// OpenKoncis - Nätkruka (skriv ut 6 st, en per krukhål)
//
// Konisk kruka som hänger i lockets hål. Kragen vilar på hålets kant,
// rötterna växer ut genom slitsarna och veken går genom hålet i botten.
// Krukan är grund för att passa den låga formen. Köpta nätkrukor på
// 5 cm ska passa i samma hål, ändra annars pot_hole_d i config.scad.
//
// Utskrift: precis som den visas, botten mot skrivbordet. Inget stöd.
// =====================================================================

include <config.scad>

module net_pot() {
    d_top = pot_hole_d - 1;      // 0,5 mm spel runt om i hålet
    // Kragen börjar strax under lockets översida, så att den sneda
    // ytan hamnar mot hålets fasade kant
    z_flare = pot_depth - (pot_hole_d + 2*hole_chamfer - d_top)/2;
    slot_z0 = pot_floor_t + 3;
    slot_z1 = z_flare - 7;
    floor_slots = 8;
    floor_slot_r0 = wick_hole_d/2 + 3;
    floor_slot_r1 = pot_bottom_d/2 - pot_wall - 2;

    difference() {
        flared_cup(pot_bottom_d, d_top, pot_rim_d, z_flare, pot_wall, pot_floor_t);
        // Rotslitsar i väggen, spetsiga upptill så de inte behöver stöd
        for (i = [0:pot_slots - 1])
            rotate([0, 0, i*360/pot_slots])
                rotate([90, 0, 0])
                    linear_extrude(pot_hole_d) polygon([
                        [-pot_slot_w/2, slot_z0],
                        [pot_slot_w/2, slot_z0],
                        [pot_slot_w/2, slot_z1 - pot_slot_w/2],
                        [0, slot_z1],
                        [-pot_slot_w/2, slot_z1 - pot_slot_w/2]
                    ]);
        // Hål för veken
        translate([0, 0, -1]) cylinder(d = wick_hole_d, h = pot_floor_t + 2);
        // Slitsar i botten
        if (floor_slot_r1 > floor_slot_r0 + 2)
            for (i = [0:floor_slots - 1])
                rotate([0, 0, (i + 0.5)*360/floor_slots])
                    translate([floor_slot_r0, -1.5, -1])
                        cube([floor_slot_r1 - floor_slot_r0, 3, pot_floor_t + 2]);
    }
}

if (is_main_part) net_pot();
