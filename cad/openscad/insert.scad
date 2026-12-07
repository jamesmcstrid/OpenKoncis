// =====================================================================
// OpenKoncis - Insatser: två smala tråg eller en rund kruka (skriv ut
// antingen 2 tråg per öppning, eller 1 rund kruka per öppning)
//
// Varje lockhalva har en stor öppning. Där sitter antingen en rund
// kruka på en platta, eller två smala tråg. Insatsen vilar på öppningens
// säte som lutar 45 grader och lyfts rakt upp. Under sätet fortsätter
// den lutande ytan som en tratt tills den möter kroppen, så det finns
// ingen vågrät avsats någonstans.
//
// Plattan sticker upp insert_lip över locket. Ovanför den sitter en krage
// med en rundad fot (insert_flare) som håller substratet, och rötterna
// växer ut genom slitsarna och veken går genom hålen i botten.
//
// Tråg: öppningen delas på mitten längs y. Båda trågen är samma del,
// det ena vridet 180 grader, så det räcker med en STL-fil. Trågets sida
// mot tvillingen är en slät lodrät kant. Två urtag i plattan släpper
// förbi lockets styrklackar, som håller trågen på plats.
//
// Rund kruka: plattan är hela öppningens kontur och kragen är rund.
//
// Utskrift: botten mot skrivbordet, precis som de visas. Inget stöd.
// =====================================================================

include <config.scad>

/* [Del] */
// Vilken insats som visas
insert_part = "trough"; // [trough:Tråg, round:Rund kruka på platta]

/* [Hidden] */
// Avstånd mellan kragens fot och plattans kant på den runda krukan
round_margin = 0.5;
// Plattans mått. Tråget är halva öppningen minus spalterna.
trough_plate_w = insert_w/2 - insert_gap - insert_twin_gap/2;
plate_l = insert_l - 2*insert_gap;
// Trågets mittlinje i öppningens koordinater (tråget på positiv x)
trough_axis_x = insert_twin_gap/2 + trough_plate_w/2;
// Höjden där hålrummets avsmalning slutar (golvets ovansida)
cav_h = insert_depth - insert_floor_t;

// Mått per insatstyp: "round" eller "trough"
function ins_base_w(kind) = kind == "round" ? insert_w - 2*insert_gap - 2*round_margin
                                            : trough_plate_w - 2*insert_foot_margin;
function ins_base_l(kind) = kind == "round" ? ins_base_w("round") : plate_l - 2*insert_foot_margin;
// Kragens ytterkontur, och hålrummets mått högst upp (z = 0)
function ins_col_w(kind) = ins_base_w(kind) - 2*insert_flare;
function ins_col_l(kind) = ins_base_l(kind) - 2*insert_flare;
function ins_w0(kind) = ins_col_w(kind) - 2*insert_collar_wall;
function ins_l0(kind) = ins_col_l(kind) - 2*insert_collar_wall;
function ins_axis_x(kind) = kind == "round" ? 0 : trough_axis_x;
// Hur mycket hålrummet smalnar per sida genom sätet (från lockets översida
// ner till sätets underkant), så att kroppen går fri från öppningens
// underkant med insert_body_clearance när insatsen lyfts ur
function ins_neck(kind) =
    max(0,
        ins_axis_x(kind) + ins_w0(kind)/2 + insert_wall
            - (insert_w/2 - insert_seat_depth - insert_body_clearance),
        ins_l0(kind)/2 + insert_wall
            - (insert_l/2 - insert_seat_depth - insert_body_clearance));
// Hur mycket smalare hålrummet är per sida på höjden z (z <= 0). Det smalnar
// i två steg: först ins_neck genom sätet, sedan insert_draft ner till
// golvets ovansida. Under sätet är väggarna alltså nästan lodräta.
function ins_inset_at(kind, z) =
    let(d = min(cav_h, max(0, -z)))
    d <= insert_seat_depth
        ? ins_neck(kind)*d/insert_seat_depth
        : ins_neck(kind) + insert_draft*(d - insert_seat_depth)/(cav_h - insert_seat_depth);
function ins_cav_w(kind, z) = ins_w0(kind) - 2*ins_inset_at(kind, z);
function ins_cav_l(kind, z) = ins_l0(kind) - 2*ins_inset_at(kind, z);
// Kroppens ytterkontur är hålrummet plus godstjockleken
function ins_body_w(kind, z) = ins_cav_w(kind, z) + 2*insert_wall;
function ins_body_l(kind, z) = ins_cav_l(kind, z) + 2*insert_wall;
// Hur långt ner (mm under lockets översida) som tratten når innan den
// är helt innanför kroppen. Tråget är smalt, där tar tratten slut tidigare.
function ins_hopper_depth(kind) =
    kind == "round" ? insert_depth
                    : min(insert_depth, trough_plate_w/2 + insert_gap - 1);

// Sektion av kragen eller kroppen: cirkel eller stadion med bredd w och längd l
module ins_shape_2d(kind, w, l) {
    if (kind == "round") circle(d = w);
    else hull() for (s = [-1, 1]) translate([0, s*(l - w)/2]) circle(d = w);
}

// Plattans kontur d mm under dess kant. Sätet och tratten lutar 1 mm
// inåt per mm nedåt på alla sidor. Tråget har en lodrät sida mot tvillingen
// i plattan, därefter lutar även den.
module ins_slice_2d(kind, d) {
    if (kind == "round") insert_opening_2d(-insert_gap - d);
    else intersection() {
        insert_opening_2d(-insert_gap - d);
        translate([insert_twin_gap/2 + d, -big/2]) square([big, big]);
    }
}

module insert_checks() {
    for (kind = ["round", "trough"]) {
        assert(ins_w0(kind) >= 20 && ins_l0(kind) >= 20,
               str("Insatsens hålrum blir för litet (", kind, "). Minska insert_flare eller insert_collar_wall."));
        assert(ins_cav_w(kind, -cav_h) >= 10 && ins_cav_l(kind, -cav_h) >= 10,
               str("Insatsens botten blir för smal (", kind, "). Minska insert_draft eller insert_body_clearance."));
        // Hålrummet får inte smalna brantare än 45 grader genom sätet
        assert(ins_neck(kind) <= insert_seat_depth,
               str("Insatsens kropp får inte plats i lockets öppning (", kind, "). Minska kragen eller öka insert_foot_margin."));
        // Kroppen ska gå fri från lockets öppning under sätet
        edge_x = ins_axis_x(kind) + ins_body_w(kind, -insert_seat_depth)/2;
        clear_w = (insert_w/2 - insert_seat_depth) - edge_x;
        clear_l = (insert_l/2 - insert_seat_depth) - ins_body_l(kind, -insert_seat_depth)/2;
        assert(clear_w >= insert_body_clearance - 0.01 && clear_l >= insert_body_clearance - 0.01,
               str("Insatsens kropp tar i lockets öppning under sätet (", kind, ": ", min(clear_w, clear_l), " mm spel)."));
    }
    assert(insert_body_clearance >= 0.5, "insert_body_clearance måste vara minst 0,5 mm.");
    assert(insert_draft >= 0, "insert_draft får inte vara negativ, då går rotklumpen inte att få ur.");
    assert(insert_collar_h > insert_lip + insert_flare + 2, "insert_collar_h är för liten för foten. Öka den eller minska insert_flare.");
    assert(insert_depth > insert_seat_depth + insert_floor_t + 10, "insert_depth är för litet, kroppen får ingen plats under sätet.");
    assert(insert_key_w + 2*insert_key_clearance < trough_plate_w/2, "Urtagen för styrklackarna är för breda.");
    echo(str("Rund kruka: platta ", insert_w - 2*insert_gap, " x ", plate_l, " mm, krage ", ins_col_w("round"),
             " mm, hålrum ", ins_w0("round"), " mm i toppen."));
    echo(str("Tråg: platta ", trough_plate_w, " x ", plate_l, " mm, krage ", ins_col_w("trough"), " x ", ins_col_l("trough"),
             " mm, hålrum ", ins_w0("trough"), " x ", ins_l0("trough"), " mm i toppen."));
    echo(str("Insatsernas botten: ", pan_inner_depth + lid_t - insert_depth, " mm över formens botten."));
    echo(str("Hålrum i botten: rund kruka ", ins_cav_w("round", -cav_h), " mm, tråg ", ins_cav_w("trough", -cav_h), " x ",
             ins_cav_l("trough", -cav_h), " mm. Tratten slutar ", trough_meet_depth(), " mm under lockets översida på tråget."));
}

// Platta med säte och tratt. Plattan går från insert_lip över locket ner
// till sätet, där tratten tar vid och lutar 45 grader tills den möter kroppen.
module ins_plate_and_hopper(kind) {
    // Plattan, lodräta kanter
    // (eps högre än insert_lip så att kragen smälter ihop med plattan)
    translate([0, 0, -insert_gap]) linear_extrude(insert_gap + insert_lip + 3*eps) ins_slice_2d(kind, 0);
    // Tratten: hörnen blir skarpa när radien tagit slut, därför två steg
    d_end = ins_hopper_depth(kind) - insert_gap;
    d_corner = insert_r - insert_gap;
    steps = d_corner > 0 && d_corner < d_end ? [0, d_corner, d_end] : [0, d_end];
    for (i = [0:len(steps) - 2])
        hull() {
            translate([0, 0, -insert_gap - steps[i]]) linear_extrude(eps) ins_slice_2d(kind, steps[i]);
            translate([0, 0, -insert_gap - steps[i + 1]]) linear_extrude(eps) ins_slice_2d(kind, steps[i + 1]);
        }
}

// Kragen med rundad fot (kvartscirkel med radie insert_flare, tangent mot
// plattan och mot kragens vägg) och rundad överkant
module ins_collar(kind) {
    n = 9;
    w = ins_col_w(kind);
    l = ins_col_l(kind);
    for (i = [0:n - 1]) {
        p0 = 90*i/n;
        p1 = 90*(i + 1)/n;
        hull() {
            translate([0, 0, insert_lip + insert_flare*(1 - cos(p0))])
                linear_extrude(eps) ins_shape_2d(kind, w + 2*insert_flare*(1 - sin(p0)), l + 2*insert_flare*(1 - sin(p0)));
            translate([0, 0, insert_lip + insert_flare*(1 - cos(p1)) - eps])
                linear_extrude(eps) ins_shape_2d(kind, w + 2*insert_flare*(1 - sin(p1)), l + 2*insert_flare*(1 - sin(p1)));
        }
    }
    // Rak kant, överst rundad
    rt = 1;
    translate([0, 0, insert_lip + insert_flare - eps])
        linear_extrude(insert_collar_h - rt - insert_lip - insert_flare + 2*eps) ins_shape_2d(kind, w, l);
    for (i = [0:3]) {
        q0 = 90*i/4;
        q1 = 90*(i + 1)/4;
        hull() {
            translate([0, 0, insert_collar_h - rt + rt*sin(q0)])
                linear_extrude(eps) ins_shape_2d(kind, w - 2*rt*(1 - cos(q0)), l - 2*rt*(1 - cos(q0)));
            translate([0, 0, insert_collar_h - rt + rt*sin(q1) - eps])
                linear_extrude(eps) ins_shape_2d(kind, w - 2*rt*(1 - cos(q1)), l - 2*rt*(1 - cos(q1)));
        }
    }
}

// Kroppen under locket: en kopp som smalnar genom sätet och sedan är
// nästan lodrät ner till botten. Skivorna ligger på de djup där lutningen byter.
module ins_body(kind) {
    depths = [0, insert_seat_depth, cav_h, insert_depth];
    for (i = [0:len(depths) - 2])
        hull() for (d = [depths[i], depths[i + 1]])
            translate([0, 0, -d]) linear_extrude(eps) ins_shape_2d(kind, ins_body_w(kind, -d), ins_body_l(kind, -d));
}

// Hålrummet: rakt ner till lockets nivå, sedan avsmalnande ner till golvet
module ins_cavity(kind) {
    depths = [0, insert_seat_depth, cav_h];
    for (i = [0:len(depths) - 2])
        hull() for (d = [depths[i], depths[i + 1]])
            translate([0, 0, -d]) linear_extrude(eps) ins_shape_2d(kind, ins_cav_w(kind, -d), ins_cav_l(kind, -d));
    translate([0, 0, -eps]) linear_extrude(insert_collar_h + 1) ins_shape_2d(kind, ins_w0(kind), ins_l0(kind));
}

// Rotslits med spetsig överkant, så den skrivs ut utan stöd. Slitsen går
// längs x genom hela kroppen. z0 är underkanten, z1 spetsen.
module ins_slot_x(len, z0, z1) {
    extrude_x(len) polygon([
        [-insert_slot_w/2, z0], [insert_slot_w/2, z0],
        [insert_slot_w/2, z1 - insert_slot_w/2], [0, z1],
        [-insert_slot_w/2, z1 - insert_slot_w/2]
    ]);
}

// Urtag i plattan för lockets styrklackar, mitt på fram- och baksidan
module ins_key_notches() {
    nw = insert_key_w + 2*insert_key_clearance;
    nd = insert_seat_depth + insert_key_clearance;
    for (s = [-1, 1])
        translate([-nw/2, s > 0 ? insert_l/2 - nd : -insert_l/2 - 1, -insert_depth - 1])
            cube([nw, nd + 1, insert_depth + insert_lip + 2]);
}

// Hur djupt under lockets översida (mm) tratten når utanför den runda
// kroppen i riktningen phi. Slitsarna måste ligga djupare än så.
// Trattens hörnradie räknas inte med, så värdet är på den säkra sidan.
function round_meet_depth(phi) =
    let(c = abs(cos(phi)), s = abs(sin(phi)))
    min([insert_depth,
         for (d = [0:0.1:insert_depth])
         let(r = ins_body_w("round", -d)/2)
         if (r*c >= insert_w/2 - d || r*s >= insert_l/2 - d) d]);

// Djupet där trågets tratt är helt innanför kroppen, på alla sidor
function trough_meet_depth() =
    min([insert_depth,
         for (d = [insert_gap:0.1:insert_depth])
         if (trough_plate_w/2 - (d - insert_gap) <= ins_body_w("trough", -d)/2 &&
             plate_l/2 - (d - insert_gap) <= ins_body_l("trough", -d)/2) d]);

// ---------------------------------------------------------------------
// Rund kruka på platta. Origo är öppningens mitt, z = 0 är lockets översida.
// ---------------------------------------------------------------------
module insert_round() {
    kind = "round";
    z_floor = -insert_depth + insert_floor_t;
    r_floor = ins_cav_w(kind, -cav_h)/2;
    wick_r1 = r_floor - 3;
    difference() {
        union() {
            ins_plate_and_hopper(kind);
            ins_collar(kind);
            ins_body(kind);
        }
        ins_cavity(kind);
        ins_key_notches();
        // Hål för veken
        translate([0, 0, -insert_depth - 1]) cylinder(d = wick_hole_d, h = insert_floor_t + 2);
        // Slitsar i botten, strålformigt
        if (wick_r1 > wick_hole_d/2 + 5)
            for (i = [0:11])
                rotate([0, 0, (i + 0.5)*30])
                    translate([wick_hole_d/2 + 3, -insert_slot_w/2, -insert_depth - 1])
                        cube([wick_r1 - wick_hole_d/2 - 3, insert_slot_w, insert_floor_t + 2]);
        // Rotslitsar i väggen, där tratten inte ligger utanför kroppen
        for (i = [0:insert_round_slots - 1]) {
            phi = i*180/insert_round_slots + 90/insert_round_slots;
            z0 = z_floor + 3;
            z1 = -(round_meet_depth(phi) + 2);
            if (z1 - z0 >= 4)
                rotate([0, 0, phi]) ins_slot_x(ins_body_w(kind, 0) + 4, z0, z1);
        }
    }
}

// ---------------------------------------------------------------------
// Tråg. side = 1 är tråget på positiv x i öppningen, side = -1 är det
// andra, samma del vriden 180 grader. Del och tvilling är lika långt
// fram som bak, så en STL-fil räcker.
// ---------------------------------------------------------------------
module insert_trough_raw() {
    kind = "trough";
    z_floor = -insert_depth + insert_floor_t;
    w1 = ins_cav_w(kind, -cav_h);
    l1 = ins_cav_l(kind, -cav_h);
    z0 = z_floor + 3;
    z1 = -(trough_meet_depth() + 2);
    // Brunnarna för veken ligger på fjärdedelarna av längden
    wick_y = l1/4;
    difference() {
        union() {
            ins_plate_and_hopper(kind);
            translate([trough_axis_x, 0, 0]) ins_collar(kind);
            translate([trough_axis_x, 0, 0]) ins_body(kind);
        }
        translate([trough_axis_x, 0, 0]) ins_cavity(kind);
        ins_key_notches();
        translate([trough_axis_x, 0, 0]) {
            // Två hål för veken
            for (s = [-1, 1])
                translate([0, s*wick_y, -insert_depth - 1]) cylinder(d = wick_hole_d, h = insert_floor_t + 2);
            // Slitsar i botten, tvärs över tråget, inte i närheten av hålen
            for (i = [-4:3]) {
                y = (i + 0.5)*insert_slot_pitch;
                if (abs(y) <= (l1 - w1)/2 - 1 && abs(abs(y) - wick_y) >= wick_hole_d/2 + insert_slot_w/2 + 2)
                    translate([-(w1/2 - 4), y - insert_slot_w/2, -insert_depth - 1])
                        cube([w1 - 8, insert_slot_w, insert_floor_t + 2]);
            }
            // Rotslitsar genom långsidorna, med spetsig överkant
            if (z1 - z0 >= 4)
                for (i = [-4:3]) {
                    y = (i + 0.5)*insert_slot_pitch;
                    if (abs(y) <= (l1 - w1)/2 - 1)
                        translate([0, y, 0]) ins_slot_x(ins_body_w(kind, 0) + 4, z0, z1);
                }
        }
    }
}

module insert_trough(side = 1) {
    if (side > 0) insert_trough_raw();
    else rotate([0, 0, 180]) insert_trough_raw();
}

// Insatserna i bruksläge i höger öppning, för sammanställningen.
// Origo är öppningens mitt, z = 0 är lockets översida.
// kind är "round" eller "troughs".
module insert_set(kind) {
    if (kind == "round") insert_round();
    else {
        insert_trough(1);
        insert_trough(-1);
    }
}

// Utskriftsläge: botten mot skrivbordet, centrerad kring origo
module insert_round_print() {
    translate([0, 0, insert_depth]) insert_round();
}
module insert_trough_print() {
    translate([-trough_axis_x, 0, insert_depth]) insert_trough(1);
}

if (is_main_part) {
    insert_checks();
    if (insert_part == "round") insert_round_print();
    else insert_trough_print();
}
