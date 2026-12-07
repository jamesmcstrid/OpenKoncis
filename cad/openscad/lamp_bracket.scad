// =====================================================================
// OpenKoncis - Lampfäste med bländskydd, för rundstav (skriv ut 2 st)
//
// Används bara när stolparna är rundstavar i trä. Med gardinskenan
// byggs lampan i stället av en lampskena med glidfästen och skal, se
// lamp_slider.scad och lamp_shell.scad.
//
// En klämring som träs på stolpen och dras åt med en M4-skruv, en
// kort arm in mot mitten och ena halvan av bländskyddet. För
// gardinskenan är klämringen en rektangulär hylsa som klämmer mot
// skenans släta sidor, så fästet kan inte vrida sig. De två
// halvorna möts mitt över formen. LED-listen ligger i rännan och hålls
// fast med buntband genom hålen, den binder också ihop halvorna.
//
// Utskrift: precis som den visas, bländskyddets översida mot
// skrivbordet. Inget stöd.
// =====================================================================

include <config.scad>

// Klämringens ytterkontur sett uppifrån
module lamp_collar_2d() {
    if (post_is_rail) rounded_rect(2*collar_hx, 2*collar_hy, 3);
    else circle(r = collar_hx);
}

// Fästets kontur sett uppifrån. Origo är stolpens mitt, positiv x
// pekar in mot formens mitt.
module lamp_bracket_outline() {
    x_end = post_center_x - shield_gap/2;
    x_start = x_end - (lamp_length/2 + lamp_end_gap);
    hull() {
        lamp_collar_2d();
        translate([x_start, -shield_w/2]) square([x_end - x_start, shield_w]);
    }
}

module lamp_bracket() {
    x_end = post_center_x - shield_gap/2;
    x_start = x_end - (lamp_length/2 + lamp_end_gap);
    ear_t = 6;
    ear_len = 8;
    screw_x = -(collar_hx + m4_clear_d/2 + 1.2);
    nut_r = (m4_nut_w + 0.3)/2/cos(30);
    // Buntbanden sitter en femtedel in från listens mitt och ände
    tie_x = [post_center_x - 0.2*lamp_length/2, post_center_x - 0.8*lamp_length/2];
    tie_y = lamp_width/2 + tie_gap/2;

    // Kabelurtaget krymper om armen är kort, och utgår om det inte får plats
    notch_w = min(cable_notch_w, x_start - collar_hx - 3);

    assert(x_start > collar_hx + 1,
           "LED-listen är för lång för avståndet mellan stolparna.");
    assert(collar_h >= shield_h, "collar_h måste vara minst lika hög som bländskyddet.");

    difference() {
        union() {
            // Översida
            linear_extrude(shield_top) lamp_bracket_outline();
            // Sidor runt om, öppet i änden där halvorna möts
            linear_extrude(shield_h) difference() {
                lamp_bracket_outline();
                offset(delta = -shield_wall) lamp_bracket_outline();
                translate([x_end - shield_wall - 1, -shield_w/2 + shield_wall])
                    square([shield_wall + 2, shield_w - 2*shield_wall]);
            }
            // Klämring
            linear_extrude(collar_h) lamp_collar_2d();
            // Öron för klämskruven
            for (s = [-1, 1])
                translate([-(collar_hx + ear_len), s > 0 ? collar_slit/2 : -collar_slit/2 - ear_t, 0])
                    cube([collar_hx + ear_len - post_hx + 1, ear_t, collar_h]);
        }
        // Hål för stolpen
        translate([0, 0, -1]) linear_extrude(collar_h + 2) post_hole_2d();
        // Slits som gör att ringen kan klämma
        translate([-(collar_hx + ear_len + 1), -collar_slit/2, -1])
            cube([collar_hx + ear_len + 1, collar_slit, collar_h + 2]);
        // Hål för M4-skruven tvärs genom öronen
        translate([screw_x, 0, collar_h/2])
            rotate([90, 0, 0]) cylinder(d = m4_clear_d, h = 60, center = true);
        // Sexkantsficka för muttern
        translate([screw_x, -(collar_slit/2 + ear_t) - eps, collar_h/2])
            rotate([-90, 30, 0]) cylinder(r = nut_r, h = 2.4, $fn = 6);
        // Hål för buntband på båda sidor om LED-listen
        for (x = tie_x, s = [-1, 1])
            translate([x, s*tie_y, 0])
                cube([tie_slot_l, tie_gap, 3*shield_top], center = true);
        // Kabelurtag i armens sidor, intill klämringen
        if (notch_w >= 4)
            translate([collar_hx + 2, -shield_w, shield_h - cable_notch_d])
                cube([notch_w, 2*shield_w, collar_h]);
    }
}

if (is_main_part) lamp_bracket();
