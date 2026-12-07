// =====================================================================
// OpenKoncis - gemensamma mått för alla utskrivna delar (v0.1)
//
// Alla delfiler läser sina mått härifrån. Ändra ett värde här, spara,
// och öppna sedan delfilen (till exempel post_mount.scad) för att se
// resultatet. Alla mått är i millimeter.
//
// Formens mått kommer från en riktig IKEA KONCIS 26x20 cm, mätt
// 2026-12-07. Höjden och kantens tjocklek är mätta med skjutmått. Övriga
// mått är avlästa från foton med tumstock och bekräftade av formens
// ägare. Rader märkta "MÄT!" är fortfarande uppskattningar. Skriv ut
// provbiten innan du skriver ut de stora delarna, se cad/README.md.
// =====================================================================

/* [Form (IKEA KONCIS)] */
// Formens längd över kanten, ytterkant till ytterkant. Handtagen räknas inte, de ligger innanför kanten (tumstock, bekräftat)
pan_body_l = 260;
// Formens bredd över kanten, ytterkant till ytterkant (tumstock, bekräftat)
pan_body_w = 199;
// Höjd från bänkskivan till kantens översida. Formen står på bottnens ytterkant (skjutmått)
pan_height = 53.7;
// Öppningens längd upptill, där väggen börjar gå ner (tumstock, bekräftat)
pan_opening_l = 246;
// Öppningens bredd upptill, där väggen börjar gå ner (tumstock, bekräftat)
pan_opening_w = 185;
// Öppningens hörnradie. Uppskattad från foto, prova med lockhörnet i provbiten (MÄT!)
pan_opening_r = 25; // MÄT!
// Kantens tjocklek längst ut. Kanten är en platt fläns med ombockad ytterkant (skjutmått: 2,5)
rim_bead_d = 2.5;
// Hur mycket varje vägg lutar inåt från öppning till botten. Uppskattat från foto (MÄT!)
pan_wall_inset = 10; // MÄT!
// Plåtens tjocklek, används bara för ritningen av formen (MÄT!)
pan_sheet_t = 0.7; // MÄT!
// Hur mycket den präglade rutan mitt i botten är upphöjd invändigt. Krukor, flottör och påfyllning sitter över rutan. Uppskattat (MÄT!)
pan_bottom_emboss = 1.5; // MÄT!

/* [Handtag på kortsidorna] */
// Handtaget är en trådbygel i en gångjärnshylsa som sitter på väggen under kanten. Nedfällt hänger det innanför kantens ytterkant.
// Fritt utrymme mellan kantens ytterkant och stolpröret
handle_clearance = 2;
// Fri bredd mellan bygelns två ben (foto: 83)
handle_loop_w = 83;
// Handtagstrådens diameter (foto: cirka 4,5)
handle_wire_d = 4.5;
// Avstånd från kantens översida ner till gångjärnshylsans mitt. Det är 7 mm luft mellan kantens undersida och hylsan (bekräftat)
handle_bracket_drop = 13.25;
// Bygelns höjd från gångjärnets mitt till greppets mitt (foto: cirka 31)
handle_loop_h = 31;
// Gångjärnshylsans diameter (foto: 7 till 8)
handle_sleeve_d = 7.5;
// Gångjärnshylsans längd (foto: 73)
handle_sleeve_l = 73;
// Hur långt innanför kantens ytterkant som hylsans utsida ligger (foto: minst 3,5)
handle_sleeve_inset = 3.5;
// Fästplåtens bredd, används bara för ritningen (foto: 102)
handle_plate_w = 102;
// Fästplåtens höjd nedanför hylsan, används bara för ritningen (foto: cirka 18)
handle_plate_h = 18;

/* [Stolpe] */
// Stolpens typ. "rail" är en gardinskena i aluminium från IKEA, "dowel" är en rundstav i trä
post_type = "rail"; // [rail:Gardinskena i aluminium, dowel:Rundstav i trä]
// Skenans långa mått, över de två öppna sidorna från läpp till läpp (skjutmått: 22,2)
rail_long = 22.2;
// Skenans korta mått, över de två släta sidorna. Inte mätt med skjutmått. Beräknat från innermåttet och godstjockleken, och ett foto av ändytan ger samma värde (MÄT!)
rail_short = 15.3; // MÄT!
// Spel mellan skena och hål, sammanlagt på varje mått. Provringen med 0,5 satt för löst
rail_clearance = 0.3; // [0:0.1:1.2]
// Skenans godstjocklek, används bara för ritningen (beräknat ur de andra måtten: 1,4)
rail_wall = 1.4;
// Den djupa kanalens innermått från läpp till liv, används bara för ritningen (skjutmått: 11,0)
rail_cavity_deep = 11.0;
// Den djupa kanalens öppning mellan läpparna (skjutmått: 7,6)
rail_slot_deep = 7.6;
// Den grunda kanalens öppning mellan läpparna (skjutmått: 9,0)
rail_slot_shallow = 9.0;
// Rundstavens diameter. 21 och 15 mm finns i svenska byggvaruhus
dowel_d = 21; // [14:0.5:22]
// Spel mellan rundstav och hål, på diametern
dowel_clearance = 0.4; // [0:0.1:1]
// Stolpens längd, används bara i sammanställningen
dowel_length = 400;

/* [Stolpfot] */
// Godstjocklek i röret runt stolpen
post_wall = 4;
// Hur djupt stolpen står i foten
post_socket_depth = 70;
// Minsta spalt mellan kanten och röret
post_gap = 1;
// Tjocklek på tungan som sticker in under formen
tongue_t = 3;
// Tungans bredd. Bred tunga gör att formen inte vickar
tongue_w = 120;
// Hur långt tungan når in under formens botten
tongue_under = 40;
// Bredd på greppet som når fram till kanten
hook_w = 30;
// Hur långt läppen når in under kanten. Flänsen sticker ut cirka 7 mm utanför väggen
hook_reach = 3;
// Läppens tjocklek längst ut
hook_lip_t = 2.5;
// Spalt mellan greppets framsida och kantens ytterkant
rim_edge_clearance = 0.5;
// Tjocklek på stödvingarna
fin_t = 4;
// Hål i stödvingarna för buntband runt handtaget
handle_tie_holes = true;

/* [Lampa och lampfäste] */
// LED-listens längd
lamp_length = 220;
// LED-listens bredd (inte köpt än, mät din list)
lamp_width = 22;
// LED-listens tjocklek (inte köpt än, mät din list)
lamp_thickness = 8;
// Hur långt bländskyddets kanter hänger nedanför LED-ytan
shield_skirt = 12;
// Godstjocklek i bländskyddets sidor
shield_wall = 2;
// Tjocklek på bländskyddets översida
shield_top = 2.4;
// Spalt mellan de två halvorna där de möts på mitten
shield_gap = 0.5;
// Spel mellan listens ände och fästets ändvägg
lamp_end_gap = 2;
// Klämringens höjd på rundstaven
collar_h = 24;
// Klämringens godstjocklek
collar_wall = 4;
// Slitsens bredd i klämringen
collar_slit = 3;
// Kabelurtagets bredd
cable_notch_w = 7;
// Kabelurtagets djup
cable_notch_d = 9;
// LED-ytans höjd över lockets översida, används bara i sammanställningen
lamp_height = 250;

/* [Lock] */
// Lockskivans tjocklek
lid_t = 3;
// Hur långt skivan når utanför öppningens innerkant. Ska vila på flänsen men sluta innanför dess ytterkant
lid_rim_overlap = 4;
// Spalt mellan styrkanten och formens vägg upptill. Väggen lutar inåt och öppningens mått är avlästa från foto, därför behövs spel
lid_lip_clearance = 3;
// Styrkantens djup ner i formen
lid_lip_depth = 5;
// Styrkantens och ribbornas tjocklek
lid_lip_wall = 2;
// Antal krukhål på längden
pot_columns = 3; // [1:4]
// Antal krukhål på bredden
pot_rows = 2; // [1:3]
// Krukhålens diameter. Ändra den här om köpta nätkrukor inte passar
pot_hole_d = 52;
// Avstånd mellan hålen på längden, 0 betyder jämn fördelning
pot_pitch_x = 0;
// Avstånd mellan hålen på bredden, 0 betyder jämn fördelning
pot_pitch_y = 0;
// Diameter på påfyllningshålet och flottörhålet
aux_hole_d = 32;
// Placera påfyllning och flottör automatiskt mellan krukorna
aux_auto = true;
// Påfyllningshålets läge [x, y] från lockets mitt när aux_auto är avstängt
fill_pos = [-39, 0];
// Flottörhålets läge [x, y] från lockets mitt när aux_auto är avstängt
float_pos = [39, 0];
// Kragens bredd på propp och flottörhållare
aux_rim_w = 4;
// Hur djupt proppen går ner under lockets undersida
plug_drop = 5;
// Fasning på hålens överkant
hole_chamfer = 0.6;
// Den raka delen av skarven mellan halvorna, räknat från översidan
seam_step = 1.5;

/* [Sarg runt formen] */
// Sarg som hänger från locket och döljer formen. false ger bara en lockskiva
lid_skirt = true;
// Sargens godstjocklek
skirt_wall = 2;
// Spalt mellan sargens insida och formens kant på långsidorna
skirt_clearance = 1.5;
// Spalt mellan sargens insida och stolpfotens stödvingar på kortsidorna. Här ska ett buntband få plats
skirt_post_clearance = 2.5;
// Spalt mellan sargens underkant och bänkskivan. Locket ska vila på formens kant, inte på sargen
skirt_floor_gap = 2;
// Sargens yttre hörnradie
skirt_corner_r = 25;
// Spalt runt stolpfoten i lockets urtag
skirt_notch_clearance = 1;

/* [Flottörbrytare] */
// Hål för flottörbrytarens gängade hals (M10)
float_hole_d = 10.5;
// Brytarens längd nedanför monteringsytan, mät din brytare
float_len_below = 52;
// Flottörens största diameter
float_body_d = 24;
// Sänkning av brytaren under lockets undersida. 0 = i lockhöjd, negativt värde = upphöjd hållare. Formen är cirka 51 mm djup i mitten och en 52 mm lång brytare behöver lyftas några millimeter
float_drop = -4; // [-20:1:20]
// Uppskattat avstånd från brytarens underkant upp till vattenytan när den larmar. Prova i ett glas vatten
float_trip_from_end = 25;

/* [Nätkruka] */
// Krukans djup under lockets översida
pot_depth = 36;
// Hur högt krukans kant sticker upp över locket. 0 ger en låg krage
pot_collar_h = 20;
// Krukans bottendiameter
pot_bottom_d = 36;
// Krukans godstjocklek
pot_wall = 1.6;
// Krukans bottentjocklek
pot_floor_t = 1.6;
// Kragens bredd utanför hålet
pot_rim_w = 5;
// Antal rotslitsar i väggen
pot_slots = 12;
// Rotslitsarnas bredd
pot_slot_w = 4;
// Hål i botten för veken
wick_hole_d = 8;

/* [Elektronikbox] */
// ESP32-kortets längd (30 stift: 51,5 mm, 38 stift: 54,4 mm)
board_l = 55;
// ESP32-kortets bredd
board_w = 28.5;
// Bygghöjd för kortet med stiftlister och Dupont-kablar
board_h = 25;
// MOSFET-modulens längd (D4184)
mosfet_l = 34;
// MOSFET-modulens bredd
mosfet_w = 17;
// Längd på en Wago 221-klämma
wago_l = 20;
// Luft mellan komponenterna
box_gap = 3;
// Fritt utrymme vid boxens kortändar, för buntband och kablar
box_end_margin = 8;
// Boxens godstjocklek i väggarna
box_wall = 2;
// Boxens bottentjocklek, rymmer spåret för rundstaven
box_floor = 3.6;
// Spårets djup i boxens baksida
box_groove_d = 2.2;
// Lockets tjocklek
box_lid_t = 2;
// Hur hårt locket klämmer. Öka om locket sitter löst
box_lid_grip = 0.25; // [0:0.05:0.6]
// USB-öppningens bredd
box_usb_w = 14;
// USB-öppningens höjd
box_usb_h = 11;
// Kabelurtagens bredd
box_notch_w = 7;
// Kabelurtagens djup
box_notch_d = 9;

/* [Kabelklämma] */
// Lampkabelns diameter
cable_d = 4;
// Kabelklämmans höjd
clip_h = 8;

/* [Skruv och buntband] */
// Frigående hål för M4
m4_clear_d = 4.4;
// Nyckelvidd för M4-mutter
m4_nut_w = 7;
// Buntbandshålens längd
tie_slot_l = 5;
// Buntbandshålens bredd
tie_slot_w = 2.2;
// Spalt för buntband mellan LED-listen och bländskyddets sida
tie_gap = 2;

/* [Utskrift] */
// Allmänt spel mellan delar som ska passa i varandra
fit_clearance = 0.3; // [0:0.05:0.8]
// Minsta vinkel per cirkelsegment
$fa = 4;
// Minsta längd per cirkelsegment
$fs = 0.6;

/* [Hidden] */
eps = 0.01;
big = 1000;
// Delfilerna ritar sin del när värdet är true. assembly.scad och
// fit_test.scad sätter det till false.
is_main_part = true;

// ---------------------------------------------------------------------
// Beräknade mått. Ändra inte här, ändra parametrarna ovan.
// ---------------------------------------------------------------------
// Hålet för rundstaven
dowel_bore = dowel_d + dowel_clearance;
post_is_rail = post_type == "rail";
// Hålets halva mått för stolpen. x pekar mot formen, y går längs
// formens kortsida. Skenan står med sitt långa mått mot formen, så att
// de släta sidorna syns framifrån och kanalerna pekar inåt och utåt.
post_hx = post_is_rail ? (rail_long + rail_clearance)/2 : dowel_bore/2;
post_hy = post_is_rail ? (rail_short + rail_clearance)/2 : dowel_bore/2;
// Rörets halva yttermått i stolpfoten. För skenan är röret lika brett
// som greppet, så att foten blir en slät pelare.
post_tube_hx = post_hx + post_wall;
post_tube_hy = post_is_rail ? max(post_hy + post_wall, hook_w/2) : post_hy + post_wall;
// Stolpens yttermått utan spel, för delar som ligger an mot den
post_body_hx = post_is_rail ? rail_long/2 : dowel_d/2;
post_body_hy = post_is_rail ? rail_short/2 : dowel_d/2;
// Avstånd från kantens ytterkant till stolpens mitt
post_offset = max(handle_clearance, post_gap) + post_tube_hx;
// Rundstavens läge räknat från formens mitt
post_center_x = pan_body_l/2 + post_offset;
// Hur långt flänsen sticker ut utanför väggens överkant
rim_overhang = (pan_body_l - pan_opening_l)/2;
// Höjd över bänkskivan
rim_top_z = tongue_t + pan_height;
lid_top_z = rim_top_z + lid_t;
post_h = tongue_t + post_socket_depth;
// Formens botten, ytterkant, räknat från mitten
pan_bottom_half_l = pan_opening_l/2 - pan_wall_inset;
// Väggens lutning, mm inåt per mm nedåt
pan_wall_slope = pan_wall_inset/pan_height;

// Lampfästet
collar_hx = post_hx + collar_wall;
collar_hy = post_hy + collar_wall;
shield_w = lamp_width + 2*tie_gap + 2*shield_wall;
shield_h = shield_top + lamp_thickness + shield_skirt;

// Krukhålens lägen
pot_px = pot_pitch_x > 0 ? pot_pitch_x : pan_opening_l/pot_columns;
pot_py = pot_pitch_y > 0 ? pot_pitch_y : pan_opening_w/pot_rows;
pot_positions = [
    for (i = [0:pot_columns - 1], j = [0:pot_rows - 1])
        [(i - (pot_columns - 1)/2)*pot_px, (j - (pot_rows - 1)/2)*pot_py]
];
pot_rim_d = pot_hole_d + 2*pot_rim_w;

// Påfyllning och flottör hamnar i de fria ytorna mellan fyra krukor,
// aldrig på skarven mitt i locket.
aux_auto_x = pot_columns == 1 ? pan_opening_l/4
           : pot_columns == 2 ? aux_hole_d/2 + 10
           : pot_columns % 2 == 1 ? pot_px/2
           : pot_px;
aux_auto_y = pot_rows == 1 ? pan_opening_w/4
           : pot_rows % 2 == 0 ? 0
           : pot_py/2;
fill_xy = aux_auto ? [-aux_auto_x, aux_auto_y] : fill_pos;
float_xy = aux_auto ? [aux_auto_x, aux_auto_y] : float_pos;
aux_body_d = aux_hole_d - 2*fit_clearance;
aux_rim_d = aux_hole_d + 2*aux_rim_w;
aux_wall = 1.6;

// Sargen går utanför stolpfötternas stödvingar. Rören sticker ut
// genom ett urtag i varje kortsida.
skirt_inner_half_l = post_center_x + fin_t/2 + skirt_post_clearance;
skirt_inner_half_w = pan_body_w/2 + skirt_clearance;
skirt_outer_l = 2*(skirt_inner_half_l + skirt_wall);
skirt_outer_w = 2*(skirt_inner_half_w + skirt_wall);
// Sargens höjd under lockets undersida
skirt_h = rim_top_z - skirt_floor_gap;
// Urtagets bredd för stolpfotens rör och grepp
skirt_notch_w = 2*(max(post_tube_hy, hook_w/2) + skirt_notch_clearance);

// Formens invändiga djup över den präglade rutan mitt i botten
pan_inner_depth = pan_height - pan_sheet_t - pan_bottom_emboss;
// Flottörbrytarens underkant över formens invändiga botten
float_end_clearance = pan_inner_depth - float_drop - float_len_below;
// Uppskattad vattennivå när brytaren larmar
float_alarm_level = float_end_clearance + float_trip_from_end;

// Elektronikboxens innermått
box_inner_l = max(board_l, mosfet_l + box_gap + wago_l) + 2*box_end_margin;
box_inner_w = board_w + mosfet_w + 3*box_gap;
box_inner_h = board_h + 3;
box_outer_l = box_inner_l + 2*box_wall;
box_outer_w = box_inner_w + 2*box_wall;
box_outer_h = box_inner_h + box_floor;
box_groove_w = 0.58*dowel_d;
// Avstånd från stolpens mitt till boxens baksida. Mot rundstaven ligger
// boxen i sitt spår, mot skenan ligger den plant.
box_back_offset = post_is_rail ? rail_long/2
                : sqrt(pow(dowel_d/2, 2) - pow(box_groove_w/2, 2));

// ---------------------------------------------------------------------
// Gemensamma hjälpmoduler
// ---------------------------------------------------------------------

// Rektangel med rundade hörn, centrerad kring origo
module rounded_rect(l, w, r) {
    rr = max(0.1, min(r, l/2 - 0.05, w/2 - 0.05));
    offset(r = rr) square([l - 2*rr, w - 2*rr], center = true);
}

// Hålet för stolpen sett uppifrån, med spel. grow gör hålet större.
module post_hole_2d(grow = 0) {
    if (post_is_rail) rounded_rect(2*(post_hx + grow), 2*(post_hy + grow), 0.6 + grow);
    else circle(r = post_hx + grow);
}

// Stolpens tvärsnitt, används bara i sammanställningen. Skenan är en
// H-profil med två kanaler. Den djupa kanalen pekar mot negativ x,
// alltså in mot formen. Där läggs lampkabeln.
module post_section_2d() {
    if (post_is_rail) {
        t = rail_wall;
        web_x = -rail_long/2 + t + rail_cavity_deep;   // livets sida mot den djupa kanalen
        // Två släta sidor
        for (s = [-1, 1])
            translate([-rail_long/2, s > 0 ? rail_short/2 - t : -rail_short/2])
                square([rail_long, t]);
        // Liv mellan sidorna
        translate([web_x, -rail_short/2]) square([t, rail_short]);
        // Läppar: djupa kanalen mot negativ x, grunda mot positiv x
        for (s = [-1, 1]) {
            translate([-rail_long/2, s > 0 ? rail_slot_deep/2 : -rail_short/2])
                square([t, (rail_short - rail_slot_deep)/2]);
            translate([rail_long/2 - t, s > 0 ? rail_slot_shallow/2 : -rail_short/2])
                square([t, (rail_short - rail_slot_shallow)/2]);
        }
    } else circle(d = dowel_d);
}

// Profil i XZ-planet som dras ut längs Y
module extrude_y(length) {
    rotate([90, 0, 0]) linear_extrude(height = length, center = true) children();
}

// Profil i YZ-planet som dras ut längs X
module extrude_x(length) {
    rotate([90, 0, 90]) linear_extrude(height = length, center = true) children();
}

// Kopp med utvikt krage, används till nätkruka, propp och
// flottörhållare. Kragen lutar 45 grader och skrivs ut utan stöd.
// Koppen står med botten mot skrivbordet.
//   d_bottom  ytterdiameter i botten
//   d_top     ytterdiameter där kragen börjar
//   d_rim     kragens ytterdiameter
//   z_flare   höjd där kragen börjar
//   wall      godstjocklek
//   floor_t   bottentjocklek
module flared_cup(d_bottom, d_top, d_rim, z_flare, wall, floor_t) {
    flare_h = (d_rim - d_top)/2;
    flare_wall = wall*1.42;
    difference() {
        union() {
            cylinder(d1 = d_bottom, d2 = d_top, h = z_flare);
            translate([0, 0, z_flare - eps])
                cylinder(d1 = d_top, d2 = d_rim, h = flare_h + eps);
        }
        // Hålrummet, bara ovanför botten
        intersection() {
            translate([0, 0, floor_t]) cylinder(d = d_rim + 2, h = z_flare + flare_h + 1);
            union() {
                translate([0, 0, -eps])
                    cylinder(d1 = d_bottom - 2*wall, d2 = d_top - 2*wall, h = z_flare + 2*eps);
                translate([0, 0, z_flare])
                    cylinder(d1 = d_top - 2*wall, d2 = d_rim - 2*flare_wall, h = flare_h + eps);
            }
        }
        translate([0, 0, z_flare + flare_h - eps])
            cylinder(d = d_rim + 1, h = 1);
    }
}
