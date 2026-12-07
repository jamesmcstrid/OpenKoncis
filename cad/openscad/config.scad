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
// Hur mycket den präglade rutan mitt i botten är upphöjd invändigt. Insatser, flottör och påfyllning sitter över rutan. Uppskattat (MÄT!)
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
// Skenans korta mått, över de två släta sidorna (skjutmått: 14,9)
rail_short = 14.9;
// Kanalernas innermått mellan de två släta sidorna. Styr glidfästets tunga (skjutmått: 12,45 till 12,6)
rail_inner_w = 12.5;
// Spel mellan skena och hål, sammanlagt på varje mått. Provringen med 0,5 satt för löst
rail_clearance = 0.3; // [0:0.1:1.2]
// Godstjocklek i skenans läppar och liv. Styr glidfästets tunga och tappar (beräknat ur de andra måtten: 1,4)
rail_wall = 1.4;
// Den djupa kanalens djup, från läpparnas insida till livet. Styr glidfästets tappar och låsskruvens längd (skjutmått: 11,0)
rail_cavity_deep = 11.0;
// Den djupa kanalens öppning mellan läpparna. Glidfästets hals går genom den (skjutmått: 7,6)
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

/* [Lampskena, glidfästen och skal] */
// LED-ytans höjd över lockets översida, används bara i sammanställningen
lamp_height = 250;
// LED-remsans bredd. Lampskenans släta sida är 22 mm bred, så två remsor på 10 mm får plats bredvid varandra
strip_w = 10;
// Antal LED-remsor bredvid varandra
strip_count = 2;
// LED-remsans tjocklek med lysdioder
strip_t = 1.6;
// LED-remsornas längd, används bara i sammanställningen
strip_length = 250;
// Tjocklek på glidfästets platta mellan stolpen och lampskenans ände
slider_plate_t = 4.5;
// Spalt mellan plattan och stolpen när låsskruven är åtdragen
slider_gap = 0.6;
// Spel på varje sida om glidfästets tunga i stolpens kanal. Öka om fästet går trögt
slider_clearance = 0.35; // [0.1:0.05:0.8]
// Tungans tjocklek inne i kanalen. Den rymmer M4-muttern och får plats även i skenans grunda kanal
slider_head_t = 6.4;
// Hur långt under lampskenan låsskruven sitter, mätt till skruvens mitt
slider_screw_drop = 6.5;
// Hur långt tapparna når in i lampskenans ändar
slider_pin_l = 10;
// Spel mellan tapparna och lampskenans kanaler
slider_pin_clearance = 0.5; // [0.2:0.05:1]
// Spel mellan lampskenans ände och glidfästets platta, i varje ände
lamp_rail_end_play = 1;
// Skalets godstjocklek i sidorna
shell_wall = 2;
// Skalets tjocklek i översidan
shell_top = 2.4;
// Luftspalt mellan lampskenan och skalet, på sidorna och ovanför. Luften kyler skenan
shell_air = 3;
// Hur långt skalets kanter hänger nedanför LED-ytan. Kanterna skymmer lysdioderna från sidan
shell_skirt = 12;
// Hur långt skalet går förbi stolpens utsida
shell_past_post = 4;
// Radie på skalets rundade överkant. Rundningen börjar på 45 grader vid översidan, som på locket
shell_edge_r = 6;
// Skalets hörnradie sett uppifrån
shell_corner_r = 7;
// Spalt runt stolpen i skalets gaffel, på varje sida
shell_post_clearance = 0.4;
// Spalt mellan de två skalhalvorna på mitten
shell_seam = 0.4;
// Höjden på snäppfingrarnas klackar, som griper in i lampskenans spår. 0 ger inga klackar, då ligger skalet löst på skenan
shell_snap = 0.5; // [0:0.1:0.8]
// Ventilationsslitsarnas bredd i skalets översida. 0 ger inga slitsar
shell_vent_w = 3;
// Ventilationsslitsarnas längd
shell_vent_l = 17;

/* [Lampfäste för rundstav] */
// Gäller bara om stolparna är rundstavar. Då används lamp_bracket.scad med en färdig LED-list i stället för lampskenan
// LED-listens längd
lamp_length = 220;
// LED-listens bredd (mät din list)
lamp_width = 22;
// LED-listens tjocklek (mät din list)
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
// Radie på lockets rundade överkant. Rundningen börjar på 45 grader vid översidan, som ligger mot skrivbordet vid utskrift
lid_edge_r = 6;
// Diameter på påfyllningshålet och flottörhålet
aux_hole_d = 32;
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
// Hur långt innanför sargens utsida som stolpfotens rör ligger. Foten står då inne i sargen och urtaget är en ficka i kortsidan
post_recess = 5;
// Höjden på huven överst på sargen, räknat nedåt från lockets översida
skirt_cap_h = 12;
// Så mycket större är huven än sargen under den, runt om. 0 ger ingen kant
skirt_cap_step = 0.8;
// Spalt mellan sargens underkant och bänkskivan. Locket ska vila på formens kant, inte på sargen
skirt_floor_gap = 2;
// Sargens yttre hörnradie
skirt_corner_r = 25;
// Spalt runt stolpfoten i lockets urtag
skirt_notch_clearance = 0.6;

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

/* [Insatser (tråg och rund kruka)] */
// Öppningens bredd, mätt från skarven mitt i locket ut mot stolpen. Två tråg delar på bredden, eller en rund kruka fyller den
insert_w = 107;
// Öppningens längd från framkant till baksida
insert_l = 125;
// Öppningens hörnradie upptill
insert_r = 14;
// Avstånd från skarven mitt i locket till öppningens kant
insert_seam_margin = 8;
// Avstånd från styrkantens insida till öppningens baksida
insert_back_margin = 2.5;
// Spalt runt plattan vid lockets översida
insert_gap = 0.35;
// Hur långt plattan sticker upp över locket
insert_lip = 0.8;
// Radie på den rundade foten där kragen möter plattan
insert_flare = 5;
// Kragens överkant över lockets översida
insert_collar_h = 20;
// Djup från lockets översida ner till insatsens botten
insert_depth = 36;
// Godstjocklek i insatsens kropp under locket
insert_wall = 1.6;
// Godstjocklek i kragen ovanför locket
insert_collar_wall = 2.3;
// Insatsens bottentjocklek
insert_floor_t = 1.6;
// Rotslitsarnas bredd
insert_slot_w = 2;
// Avstånd mellan rotslitsarna i tråget
insert_slot_pitch = 12;
// Antal rotslitsar i den runda krukan (varje slits går tvärs genom krukan)
insert_round_slots = 12;
// Styrklackens bredd. Klackarna i locket håller tråget på plats
insert_key_w = 3;
// Spel mellan styrklack och urtag i insatsen
insert_key_clearance = 0.3;
// Spalt mellan de två trågen
insert_twin_gap = 0.4;
// Avstånd mellan trågets krage (med fot) och plattans kant
insert_foot_margin = 1.5;
// Spel mellan insatsens kropp och öppningens underkant när insatsen lyfts ur. Kroppen smalnar av så här mycket innanför öppningen
insert_body_clearance = 1;
// Hur mycket kroppen smalnar per sida från sätets underkant ner till botten. Lite släpp gör det lättare att få ur rotklumpen
insert_draft = 1.5;
// Hål i botten för veken
wick_hole_d = 8;

/* [Stolpkrage] */
// Radie på den rundade foten på kragen
boot_flare = 7;
// Höjd på det raka stycket längst ner innan foten rundas
boot_lip = 0.8;
// Godstjocklek runt stolpfotens hålrum
boot_wall = 2;
// Godstjocklek bakom hålrummet, på den plana baksidan
boot_back_wall = 1.6;
// Godstjocklek i halsen runt stolpen
boot_neck_wall = 2.4;
// Kragens totala höjd över lockets översida
boot_h = 25;
// Höjd där axeln börjar smalna av mot halsen
boot_neck_start = 23;
// Spel mellan hålrummet och stolpfotens rör och grepp, åt sidorna och framåt
boot_clearance = 0.6;
// Spel mellan hålrummets baksida och rörets ytterkant
boot_back_clearance = 0.3;
// Spel mellan hålrummets tak och rörets överkant
boot_roof_gap = 0.5;
// Kragens yttre hörnradie. Håll den låg så att väggen i hörnen inte blir tunn
boot_corner_r = 2.5;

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
// Fritt avstånd mellan stolpfotens överkant och boxens underkant. Med 60 mm går höger lockhalva att lyfta av under boxen med stolpkragen ovanpå. Med 30 mm kan lampan sänkas 3 cm längre, men då måste stolparna lyftas ur fötterna innan lockhalvan går av
box_mount_gap = 60;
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

// Lampfästet för rundstav
collar_hx = post_hx + collar_wall;
collar_hy = post_hy + collar_wall;
shield_w = lamp_width + 2*tie_gap + 2*shield_wall;
shield_h = shield_top + lamp_thickness + shield_skirt;

// Lampskenan är en bit av samma gardinskena som stolparna. Den ligger
// tvärs mellan stolparna med en slät sida nedåt.
// De två släta sidornas godstjocklek
rail_side_wall = (rail_short - rail_inner_w)/2;
// Den grunda kanalens djup, från läpparnas insida till livet
rail_cavity_shallow = rail_long - 3*rail_wall - rail_cavity_deep;
// Lampskenans längd: avståndet mellan glidfästenas plattor minus spelet,
// avrundat nedåt till hel millimeter
lamp_rail_length = floor(2*(post_center_x - rail_long/2 - slider_gap - slider_plate_t - lamp_rail_end_play));
// Glidfästets höjd nedanför lampskenans undersida
slider_drop = slider_screw_drop + m4_clear_d/2 + 1.4;
// Skalets mått. Höjderna räknas från lampskenans undersida.
shell_inner_w = rail_long + 2*shell_air;
shell_w = shell_inner_w + 2*shell_wall;
shell_z0 = -(strip_t + shell_skirt);
shell_z1 = rail_short + shell_air + shell_top;
// Skalets längd från mitten till ytteränden
shell_x_end = post_center_x + rail_long/2 + shell_past_post;

// Lockets öppningar för insatserna. Höger öppning räknas från skarven,
// vänster är spegelbilden. Origo för öppningen är dess mitt.
// Ribborna och sätet under skivan går lika djupt som styrkanten
lid_rib_depth = lid_lip_depth;
// Styrkantens insida
lip_inner_l = pan_opening_l/2 - lid_lip_clearance - lid_lip_wall;
lip_inner_w = pan_opening_w/2 - lid_lip_clearance - lid_lip_wall;
insert_cx = insert_seam_margin + insert_w/2;
insert_y_back = lip_inner_w - insert_back_margin;
insert_y_front = insert_y_back - insert_l;
insert_cy = (insert_y_back + insert_y_front)/2;
// Sätets djup: från lockets översida till sätets nedre kant (45 grader)
insert_seat_depth = lid_t + lid_rib_depth;

// Lockets rundade överkant: rundningen börjar 45 grader vid översidan.
// Höjd under översidan där den blir lodrät, och inbuktning vid översidan
edge_arc_h = lid_edge_r*sin(45);
edge_top_inset = lid_edge_r*(1 - cos(45));

// Påfyllning och flottör ligger i remsan framför öppningarna, mitt
// emellan styrkanten och öppningens framkant
aux_y = (insert_y_front - lip_inner_w)/2;
fill_xy = [-insert_cx, aux_y];
float_xy = [insert_cx, aux_y];
aux_body_d = aux_hole_d - 2*fit_clearance;
aux_rim_d = aux_hole_d + 2*aux_rim_w;
aux_wall = 1.6;

// Sargen går utanför stolpfötternas rör, post_recess mm innanför
// sargens utsida. Rören står i ett urtag i varje kortsida.
skirt_inner_half_l = post_center_x + post_tube_hx + post_recess - skirt_wall;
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

// Insatsöppningens kontur, centrerad kring origo. grow < 0 krymper den.
// Ett negativt grow på d mm ger sätets kontur d mm under översidan.
// När hörnradien tagit slut blir hörnen skarpa.
module insert_opening_2d(grow = 0) {
    if (insert_r + grow > 0.1) rounded_rect(insert_w + 2*grow, insert_l + 2*grow, insert_r + grow);
    else square([insert_w + 2*grow, insert_l + 2*grow], center = true);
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
            translate([-rail_long/2, s > 0 ? rail_short/2 - rail_side_wall : -rail_short/2])
                square([rail_long, rail_side_wall]);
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

// Kopp med utvikt krage, används till propp och flottörhållare. Kragen lutar 45 grader och skrivs ut utan stöd.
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
