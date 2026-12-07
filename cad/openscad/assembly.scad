// =====================================================================
// OpenKoncis - Sammanställning (inte för utskrift)
//
// Ställer alla delar på en ritad form med stolpar, LED-list,
// handtag och flottörbrytare. Insatserna (rund kruka eller två tråg)
// väljs per lockhalva. Används för översiktsbilden och för att
// se att delarna inte krockar. Formen och handtagen är ritade efter
// måtten i config.scad.
// =====================================================================

include <config.scad>
include <post_mount.scad>
include <lamp_bracket.scad>
include <lid.scad>
include <insert.scad>
include <post_collar.scad>
include <electronics_box.scad>
include <cable_clip.scad>

/* [Visa] */
// Visa formen
show_pan = true;
// Visa locket med propp och flottörhållare
show_lid = true;
// Visa insatserna
show_inserts = true;
// Visa stolpkragarna
show_collars = true;
// Visa lampfästen och LED-list
show_lamp = true;
// Visa elektronikbox och kabelklämmor
show_box = true;
// Vattennivå i formen i mm, 0 = inget vatten
water_level = 0;
// Skär bort främre halvan för att se in i formen
cutaway = false;

/* [Insatser] */
// Insats i vänster öppning
left_insert = "round"; // [round:Rund kruka på platta, troughs:Två smala tråg]
// Insats i höger öppning
right_insert = "troughs"; // [round:Rund kruka på platta, troughs:Två smala tråg]

/* [Hidden] */
is_main_part = false;
// Sätts till false av filer som bara vill låna modulerna härifrån
draw_assembly = true;

// Formens utsida som solid kropp, botten på z = 0
module mock_pan_body(grow = 0) {
    bl = 2*pan_bottom_half_l + 2*grow;
    bw = pan_opening_w - 2*pan_wall_inset + 2*grow;
    br = max(6, pan_opening_r - pan_wall_inset) + grow;
    hull() {
        linear_extrude(eps) rounded_rect(bl, bw, br);
        translate([0, 0, pan_height - eps])
            linear_extrude(eps) rounded_rect(pan_opening_l + 2*grow, pan_opening_w + 2*grow, pan_opening_r + grow);
    }
}

// Formen: plåtskal med platt fläns och ombockad ytterkant
module mock_pan() {
    rim_r = pan_opening_r + rim_overhang;
    difference() {
        mock_pan_body(pan_sheet_t);
        translate([0, 0, pan_sheet_t]) mock_pan_body(0);
    }
    // Fläns
    translate([0, 0, pan_height - pan_sheet_t])
        linear_extrude(pan_sheet_t) difference() {
            rounded_rect(pan_body_l, pan_body_w, rim_r);
            rounded_rect(pan_opening_l, pan_opening_w, pan_opening_r);
        }
    // Ombockad ytterkant
    translate([0, 0, pan_height - rim_bead_d])
        linear_extrude(rim_bead_d) difference() {
            rounded_rect(pan_body_l, pan_body_w, rim_r);
            rounded_rect(pan_body_l - 2*rim_bead_d, pan_body_w - 2*rim_bead_d, rim_r - rim_bead_d);
        }
}

// Nedfällt handtag på höger kortsida (positiv x): fästplåt med
// gångjärnshylsa på väggen och en trådbygel som hänger rakt ner
module mock_handle() {
    px = pan_body_l/2 - handle_sleeve_inset - handle_sleeve_d/2;   // gångjärnets mitt
    pz = pan_height - handle_bracket_drop;
    hy = handle_loop_w/2 + handle_wire_d/2;
    module wire(a, b) {
        hull() {
            translate(a) sphere(d = handle_wire_d, $fn = 16);
            translate(b) sphere(d = handle_wire_d, $fn = 16);
        }
    }
    // Bygel
    wire([px, -hy, pz], [px, hy, pz]);
    wire([px, -hy, pz], [px, -hy, pz - handle_loop_h]);
    wire([px, hy, pz], [px, hy, pz - handle_loop_h]);
    wire([px, -hy, pz - handle_loop_h], [px, hy, pz - handle_loop_h]);
    // Gångjärnshylsa
    translate([px, 0, pz]) rotate([90, 0, 0])
        cylinder(d = handle_sleeve_d, h = handle_sleeve_l, center = true, $fn = 24);
    // Fästplåt mot väggen
    translate([px - handle_sleeve_d/2 - 0.5, -handle_plate_w/2, pz - handle_plate_h])
        cube([1, handle_plate_w, handle_plate_h]);
}

// Flottörbrytare, monteringsytan på z = 0
module mock_float_switch() {
    translate([0, 0, -3]) cylinder(d = 16, h = 3, $fn = 6);
    translate([0, 0, -float_len_below]) cylinder(d = 9, h = float_len_below);
    translate([0, 0, -float_len_below + 2]) cylinder(d = float_body_d, h = 18);
    cylinder(d = 10, h = 14);
    translate([0, 0, 2.4]) cylinder(d = 19, h = 4, $fn = 6);
}

// Flottörhållaren i bruksläge, lockets undersida på z = 0
module float_cup_in_use() {
    if (float_drop >= 0) translate([0, 0, -float_drop]) float_cup();
    else translate([0, 0, float_cup_z()]) rotate([180, 0, 0]) float_cup();
}

// Höjd för flottörbrytarens monteringsyta över lockets undersida
function float_mount_z() = float_drop >= 0 ? -float_drop : float_cup_z() - 2.4;

// Lampfästenas överkant
lamp_top_z = lid_top_z + lamp_height + lamp_thickness + shield_top;

// Så här tas en lockhalva av: lyft den rakt upp tills sargens underkant
// är över stödvingen vid urtagets kant, luta upp kanten i skarven så att
// sargen går fri från den andra halvan, och dra halvan in mot mitten tills
// stolpen har lämnat urtaget. Stolpkragen ligger kvar på locket och följer
// med upp längs stolpen. Locket och kragen kommer då in under
// elektronikboxen, därför måste boxen sitta högt nog.
// Stödvingens höjd vid urtagets kant (samma form som i post_mount.scad)
fin_grip_top = min(post_h, rim_top_z + 8);
fin_knee_z = min(fin_grip_top - 6, tongue_t + 42);
fin_edge_y = skirt_notch_w/2;
fin_z_at_notch = fin_edge_y <= hook_w/2 ? fin_grip_top
               : max(tongue_t, tongue_t + ((tongue_w - 10)/2 - fin_edge_y)/((tongue_w - 10)/2 - hook_w/2)*(fin_knee_z - tongue_t));
// Hur högt locket måste lyftas (mm) och hur mycket luft som blir kvar under
// boxen. Stolpkragen ligger kvar på locket och följer med upp, så den
// ska också få plats under boxen.
lock_lift = lid_skirt ? fin_z_at_notch + 0.5 - skirt_floor_gap : lid_lip_depth + 1;
lock_lift_window = (post_h + box_mount_gap) - (lid_top_z + lock_lift) - boot_h;

module place_post(side) {
    translate([side*post_center_x, 0, 0]) rotate([0, 0, side > 0 ? 0 : 180]) children();
}

module assembly() {
    // Form med handtag, står på stolpfötternas tungor
    if (show_pan) translate([0, 0, tongue_t]) {
        color("lightsteelblue") mock_pan();
        if (handle_clearance > 0) color("dimgray") {
            mock_handle();
            rotate([0, 0, 180]) mock_handle();
        }
        if (water_level > 0) color("deepskyblue", 0.5)
            intersection() {
                translate([0, 0, pan_sheet_t]) mock_pan_body(-0.2);
                translate([-big/2, -big/2, 0]) cube([big, big, pan_sheet_t + water_level]);
            }
    }
    // Stolpfötter och stolpar. Skenans djupa kanal pekar in mot formen.
    for (side = [-1, 1]) {
        color("darkorange") place_post(side) post_mount();
        color(post_is_rail ? "white" : "burlywood") place_post(side) translate([0, 0, tongue_t])
            linear_extrude(dowel_length, convexity = 6) post_section_2d();
    }
    // Lock, propp, flottörhållare och flottörbrytare
    if (show_lid) translate([0, 0, rim_top_z]) {
        color("whitesmoke") lid_left();
        color("gainsboro") lid_right();
        color("darkorange") translate([fill_xy[0], fill_xy[1], -plug_drop]) fill_plug();
        translate([float_xy[0], float_xy[1], 0]) {
            color("darkorange") float_cup_in_use();
            color("dimgray") translate([0, 0, float_mount_z()]) mock_float_switch();
        }
    }
    // Insatser. Vänster öppning är spegelbilden av höger.
    if (show_inserts) color("seagreen") {
        translate([insert_cx, insert_cy, lid_top_z]) insert_set(right_insert);
        mirror([1, 0, 0]) translate([insert_cx, insert_cy, lid_top_z]) insert_set(left_insert);
    }
    // Stolpkragar: glider ner över stolpen och vilar på locket
    if (show_collars) color("darkorange")
        for (side = [-1, 1]) place_post(side) translate([0, 0, lid_top_z]) post_collar();
    // Lampfästen och LED-list
    if (show_lamp) {
        color("darkorange") {
            translate([post_center_x, 0, lamp_top_z]) rotate([0, 180, 0]) lamp_bracket();
            translate([-post_center_x, 0, lamp_top_z]) rotate([180, 0, 0]) lamp_bracket();
        }
        color("white") translate([-lamp_length/2, -lamp_width/2, lamp_top_z - shield_top - lamp_thickness])
            cube([lamp_length, lamp_width, lamp_thickness]);
    }
    // Elektronikbox och kabelklämmor på höger stolpe
    if (show_box) {
        box_x = post_center_x + box_back_offset;
        // Boxen sitter box_mount_gap över stolpfoten. Locket lyfts under den
        // när en halva tas av, se lock_lift_window.
        box_z = post_h + box_mount_gap + box_outer_l/2;
        color("darkorange") translate([box_x, 0, box_z]) rotate([0, 0, 180]) rotate([0, -90, 0]) {
            electronics_box();
            translate([0, 0, box_outer_h + box_lid_t]) rotate([180, 0, 0]) electronics_box_lid();
        }
        color("darkorange") for (z = [box_z + box_outer_l/2 + 25, lamp_top_z - collar_h - 25])
            translate([post_center_x, 0, z]) rotate([0, 0, post_is_rail ? 0 : 90]) cable_clip();
    }
}

if (draw_assembly) {
    lid_checks();
    insert_checks();
    boot_checks();
    if (lock_lift_window >= 3)
        echo(str("Lockhalva av: lyft ", lock_lift, " mm, sedan in mot mitten. Fritt utrymme mellan stolpkragen och boxen: ",
                 lock_lift_window, " mm."));
    else
        echo(str("Obs: boxen sitter så lågt att höger lockhalva inte går att ta av med stolpen på plats. ",
                 "Halvan ska lyftas ", lock_lift, " mm med stolpkragen ovanpå, och det fattas ", 3 - lock_lift_window,
                 " mm under boxen. Lyft stolparna ur fötterna först, eller öka box_mount_gap."));
    if (cutaway)
        difference() {
            assembly();
            translate([-big/2, -big, -1]) cube([big, big, big]);
        }
    else assembly();
}
