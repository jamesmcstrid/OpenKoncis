// =====================================================================
// OpenKoncis - Glidfäste för lampskenan (skriv ut 2 st, likadana)
//
// Lampskenan är en tredje bit av gardinskenan. Den ligger tvärs mellan
// stolparna med en slät sida nedåt, och LED-remsorna klistras på
// undersidan. Glidfästet bär skenans ände och består av tre delar:
//
//   Tunga   glider i stolpens kanal, bakom kanalens läppar. Kanalen
//           är öppen upptill, så fästet träs på från stolpens topp.
//   Platta  sitter mellan stolpen och lampskenans ände och täcker
//           sågsnittet. Nedanför skenan sitter låsskruven.
//   Tappar  två kilar som sticker in i lampskenans kanaler. Skenan
//           hänger på tapparnas översida.
//
// Låsskruven (M4 x 20) går genom plattan och tungan och trycker mot
// kanalens botten. Muttern ligger i en ficka i tungan och skjuts in
// underifrån. När skruven dras åt kläms tungan mot läpparnas insida
// och fästet sitter fast.
//
// Fästet passar bara gardinskenan. Med rundstav används lamp_bracket.scad.
//
// Origo är stolpens mitt, negativ x pekar mot formen och z = 0 är
// lampskenans undersida, där LED-remsorna sitter.
//
// Utskrift: stående, precis som den visas. Inget stöd.
// =====================================================================

include <config.scad>

/* [Hidden] */
sl_x_post = -rail_long/2;                       // stolpens sida mot formen
sl_x_lip = sl_x_post + rail_wall;               // läpparnas insida
sl_x_plate1 = sl_x_post - slider_gap;           // plattans sida mot stolpen
sl_x_plate0 = sl_x_plate1 - slider_plate_t;     // plattans sida mot lampskenan
sl_z0 = -slider_drop;                           // fästets undersida
sl_z1 = rail_short;                             // fästets översida, i höjd med lampskenan
// Halsen går genom spåret mellan läpparna, huvudet ligger bakom dem.
// Halsen är smal nog för båda kanalernas spår.
sl_neck_w = min(rail_slot_deep, rail_slot_shallow) - 0.5;
sl_head_w = rail_inner_w - 2*slider_clearance;
// Fickan för M4-muttern
sl_nut_w = m4_nut_w + 0.3;
sl_nut_t = 3.5;
sl_nut_front = 1.8;                             // gods mellan muttern och läpparna
// Fickans raka del slutar strax över mutterns övre hörn
sl_nut_top = -slider_screw_drop + m4_nut_w/2/cos(30) + 0.3;
// Tapparna ligger så att de går in i båda kanalerna, vilken av dem som än
// hamnar på vilken sida. Den inre gränsen har 0,5 mm extra marginal,
// eftersom livets tjocklek inte är mätt.
sl_pin_in = -rail_long/2 + 2*rail_wall + rail_cavity_deep + slider_pin_clearance + 0.5;
sl_pin_out = rail_long/2 - rail_wall - slider_pin_clearance;
sl_pin_top = rail_short - rail_side_wall - 0.4; // skenan hänger 0,4 mm lägre än ritat
sl_pin_tip = 1.2;                               // tappens höjd längst ut
// Avstånd från plattans framsida till kanalens botten. Så lång måste skruven vara
sl_screw_reach = slider_plate_t + slider_gap + rail_wall + rail_cavity_deep;

module slider_checks() {
    assert(post_is_rail, "Glidfästet passar bara gardinskenan. Med rundstav används lamp_bracket.scad.");
    assert(sl_neck_w - m4_clear_d >= 2.4, "Halsen blir för tunn runt skruvhålet.");
    assert(sl_head_w - sl_nut_w >= 3.2, "Tungan blir för tunn runt mutterfickan.");
    assert(slider_head_t >= sl_nut_front + sl_nut_t + 0.8, "slider_head_t är för liten för mutterfickan.");
    assert(slider_head_t <= rail_cavity_deep - 1, "slider_head_t är för stor för stolpens kanal.");
    assert(sl_nut_top + sl_nut_w/2 <= sl_z1 - 2, "Mutterfickan når för högt upp i tungan.");
    assert(sl_pin_out - sl_pin_in >= 3, "Tapparna blir för tunna. Kontrollera skenans mått.");
    assert(rail_side_wall >= 0.8 && rail_side_wall <= 2.5,
           "Skenans släta sidor blir orimligt tunna eller tjocka. Kontrollera rail_short och rail_inner_w.");
    assert(sl_pin_top - sl_pin_tip - slider_pin_l >= rail_side_wall + 0.5,
           "slider_pin_l är för stor, tapparna tar i lampskenans undersida.");
    assert(sl_screw_reach + 1.5 <= 20,
           "En M4 x 20 når inte kanalens botten med marginal. Minska slider_plate_t eller ta en längre skruv.");
    if (slider_head_t > rail_cavity_shallow)
        echo(str("Obs: tungan får bara plats i skenans djupa kanal. Vänd stolparna så att den djupa kanalen pekar mot formen."));
}

// Låda som är fasad i bredd upptill och nedtill. Fasen nedtill tar upp
// att första lagret flyter ut, fasen upptill gör fästet lätt att trä på.
module slider_bar(x0, x1, w, c = 0.5) {
    hull() {
        translate([x0, -(w/2 - c), sl_z0]) cube([x1 - x0, w - 2*c, eps]);
        translate([x0, -w/2, sl_z0 + c]) cube([x1 - x0, w, sl_z1 - sl_z0 - 2*c]);
        translate([x0, -(w/2 - c), sl_z1 - eps]) cube([x1 - x0, w - 2*c, eps]);
    }
}

// Skruvhålets tvärsnitt: en cirkel med 45 graders tak
module slider_hole_2d() {
    r = m4_clear_d/2;
    circle(r = r);
    polygon([[-r*cos(45), r*sin(45)], [r*cos(45), r*sin(45)], [0, r/cos(45)]]);
}

// En tapp. Undersidan lutar 45 grader så att den skrivs ut utan stöd.
module slider_pin() {
    rotate([90, 0, 0]) linear_extrude(sl_pin_out - sl_pin_in, center = true)
        polygon([[sl_x_plate0 + eps, sl_pin_top],
                 [sl_x_plate0 - slider_pin_l, sl_pin_top],
                 [sl_x_plate0 - slider_pin_l, sl_pin_top - sl_pin_tip],
                 [sl_x_plate0 + eps, sl_pin_top - sl_pin_tip - slider_pin_l]]);
}

module lamp_slider() {
    difference() {
        union() {
            // Platta
            translate([0, 0, sl_z0]) linear_extrude(sl_z1 - sl_z0)
                translate([(sl_x_plate0 + sl_x_plate1)/2, 0]) rounded_rect(slider_plate_t, rail_long, 1);
            // Hals genom spåret
            slider_bar(sl_x_plate1 - eps, sl_x_lip + eps, sl_neck_w);
            // Huvud bakom läpparna
            slider_bar(sl_x_lip, sl_x_lip + slider_head_t, sl_head_w);
            // Tappar in i lampskenans kanaler
            for (s = [-1, 1]) translate([0, s*(sl_pin_in + sl_pin_out)/2, 0]) slider_pin();
        }
        // Hål för låsskruven, rakt igenom. Hålet är droppformat upptill
        // så att det skrivs ut utan stöd.
        translate([sl_x_plate0 - 1, 0, -slider_screw_drop]) rotate([90, 0, 90])
            linear_extrude(slider_plate_t + slider_gap + rail_wall + slider_head_t + 2) slider_hole_2d();
        // Mutterficka, öppen nedåt och med snedtak
        translate([sl_x_lip + sl_nut_front, 0, 0]) rotate([90, 0, 90]) linear_extrude(sl_nut_t)
            polygon([[-sl_nut_w/2, sl_z0 - 1], [sl_nut_w/2, sl_z0 - 1], [sl_nut_w/2, sl_nut_top],
                     [0, sl_nut_top + sl_nut_w/2], [-sl_nut_w/2, sl_nut_top]]);
    }
}

if (is_main_part) {
    slider_checks();
    echo(str("Glidfäste: låsskruv M4 x 20. Skruven når kanalens botten efter ", sl_screw_reach,
             " mm, huvudet står då ", 20 - sl_screw_reach, " mm ut från plattan."));
    translate([0, 0, slider_drop]) lamp_slider();
}
