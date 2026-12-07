// =====================================================================
// OpenKoncis - Elektronikbox med lock
//
// Enkel låda för ESP32-kortet, MOSFET-modulen och två Wago 221.
// Korten fästs med dubbelhäftande tejp, klonkort skiljer sig för mycket
// åt för fasta fästen. Boxen sitter på stolpen med två buntband
// genom hålen i botten. Mot en rundstav hindrar spåret på baksidan
// boxen från att vrida sig. Mot gardinskenan är baksidan plan och
// buntbanden går tätt intill skenans sidor. Kablarna läggs i urtagen i
// kortänden innan locket trycks på, så inga kontakter behöver träs
// genom hål.
//
// Utskrift: lådan med botten mot skrivbordet, locket med utsidan mot
// skrivbordet (så som de visas). Inget stöd.
// =====================================================================

include <config.scad>

/* [Del] */
// Vilken del som visas
box_part = "both"; // [tray:Låda, lid:Lock, both:Båda bredvid varandra]

/* [Hidden] */
// ESP32-kortets mittlinje i sidled, kortet ligger längs ena långsidan
box_board_y = -box_inner_w/2 + box_gap + board_w/2;
// Buntbandens läge i längsled
box_tie_x = box_inner_l/2 - 3.5;

// Lådan. x = längs stolpen (kabeländen vid negativ x), z = 0 är
// baksidan som ligger mot stolpen.
module electronics_box() {
    tie_y = post_body_hy + 2.5;
    notch_y = [-box_inner_w/2 + 8, 0, box_inner_w/2 - 8];

    difference() {
        linear_extrude(box_outer_h) rounded_rect(box_outer_l, box_outer_w, 3);
        // Innerutrymme
        translate([0, 0, box_floor])
            linear_extrude(box_outer_h) rounded_rect(box_inner_l, box_inner_w, 1.5);
        // Spår för rundstaven på baksidan, 45 graders sidor. Skenan
        // är plan och behöver inget spår.
        if (!post_is_rail) extrude_x(box_outer_l + 2) polygon([
            [-box_groove_w/2, -eps],
            [box_groove_w/2, -eps],
            [box_groove_w/2 - box_groove_d, box_groove_d],
            [-box_groove_w/2 + box_groove_d, box_groove_d]
        ]);
        // Hål för de två buntbanden runt stolpen
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx*box_tie_x, sy*tie_y, box_floor/2])
                cube([tie_slot_l, tie_slot_w, box_floor + 2], center = true);
        // Hål för buntband som dragavlastning, vid kabeländen
        for (sy = [-1, 1], y = [box_inner_w/2 - 10, box_inner_w/2 - 3])
            translate([-box_tie_x, sy*y, box_floor/2])
                cube([tie_slot_l, tie_slot_w, box_floor + 2], center = true);
        // Kabelurtag i kortänden, öppna uppåt. Det mittersta är reserv,
        // till exempel för en I2C-sensor.
        for (y = notch_y)
            translate([-box_outer_l/2 - 1, y, box_outer_h - box_notch_d + box_notch_w/2]) {
                rotate([0, 90, 0]) cylinder(d = box_notch_w, h = box_wall + 2);
                translate([0, -box_notch_w/2, 0]) cube([box_wall + 2, box_notch_w, box_notch_d]);
            }
        // Öppning för att nå USB-porten när kortet ska programmeras
        translate([-box_outer_l/2 - 1, box_board_y - box_usb_w/2, box_floor])
            cube([box_wall + 2, box_usb_w, box_usb_h]);
    }
}

// Locket, ritat med utsidan nedåt. Två lister klämmer mot lådans
// långsidor.
module electronics_box_lid() {
    rail_t = 1.6;
    rail_h = 6;
    rail_l = box_inner_l - 4;
    rail_y = box_inner_w/2 - fit_clearance - rail_t;
    vent_n = 5;
    vent_l = min(26, box_inner_w - 24);

    difference() {
        union() {
            linear_extrude(box_lid_t) rounded_rect(box_outer_l, box_outer_w, 3);
            for (s = [-1, 1]) {
                // Klämlist
                translate([-rail_l/2, s > 0 ? rail_y : -rail_y - rail_t, box_lid_t - eps])
                    cube([rail_l, rail_t, rail_h + eps]);
                // Små åsar som ger klämkraften
                for (x = [-rail_l/3, 0, rail_l/3])
                    translate([x, s*(rail_y + rail_t), box_lid_t - eps])
                        intersection() {
                            cylinder(r = fit_clearance + box_lid_grip, h = rail_h + eps, $fn = 24);
                            translate([-5, s > 0 ? 0 : -5, 0]) cube([10, 5, rail_h + 1]);
                        }
            }
        }
        // Ventilationsslitsar
        for (i = [0:vent_n - 1])
            translate([(i - (vent_n - 1)/2)*7, 0, 0])
                cube([2.2, vent_l, 3*box_lid_t], center = true);
    }
}

if (is_main_part) {
    echo(str("Elektronikbox: innermått ", box_inner_l, " x ", box_inner_w, " x ", box_inner_h,
             " mm, yttermått ", box_outer_l, " x ", box_outer_w, " x ", box_outer_h + box_lid_t, " mm."));
    if (box_part == "tray") electronics_box();
    else if (box_part == "lid") electronics_box_lid();
    else {
        electronics_box();
        translate([0, box_outer_w + 8, 0]) electronics_box_lid();
    }
}
