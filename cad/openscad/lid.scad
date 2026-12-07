// =====================================================================
// OpenKoncis - Lock i två halvor, propp och flottörhållare
//
// Lockskivan vilar på formens fläns och styrs av en kant som går
// ner i öppningen. Halvorna möts i en sned överlappsfog: vänster halva
// har en kil som går in under höger halva, så inget ljus kommer
// igenom skarven. Lägg vänster halva först, sedan höger.
//
// Varje halva har en stor öppning för en insats (se insert.scad): två
// smala tråg eller en rund kruka. Öppningen har ett säte som lutar 45
// grader, och insatsen lyfts rakt upp. Två små klackar i sätet, mitt på
// framkanten och baksidan, håller varje tråg på plats.
//
// Med lid_skirt = true får locket en sarg som hänger ner runt formen
// och döljer den. Överkanten är rundad och de översta millimetrarna är
// en aning bredare än sargen (huven). Sargen är så lång att stolpfötterna
// står innanför den. Foten står i ett urtag i varje kortsida. Urtaget är
// öppet utåt, så lockhalvan kan lyftas rakt upp och sedan dras in mot
// mitten. Lyft den så högt att sargens underkant går över stödvingarna.
//
// Påfyllningshålet och flottörhålet ligger i remsan framför öppningarna
// och är lika stora. Proppen och flottörhållaren är lösa delar som
// ställs i hålen.
//
// Utskrift: lockhalvorna skrivs med översidan mot skrivbordet (så som
// de visas här). Proppen och flottörhållaren visas också i sitt
// utskriftsläge. Inget stöd.
// =====================================================================

include <config.scad>

/* [Del] */
// Vilken del som visas
lid_part = "both"; // [left:Vänster lockhalva, right:Höger lockhalva, plug:Påfyllningspropp, float_cup:Flottörhållare, both:Hela locket (förhandsvisning)]

/* [Hidden] */
// Hur långt kilen i skarven når in under höger halva
seam_reach = lid_t - seam_step + lid_rib_depth - 1;
// Fogbandets bredd på vardera sidan om kilen
seam_band = 4;
// Luft runt stolpfotens tunga där den går ut under sargen
skirt_tongue_margin = 2;
// Sätesringens tjocklek under skivan (vinkelrätt mot sätet) och dess
// vågräta mått
seat_ring_t = lid_lip_wall;
seat_ring_h = seat_ring_t*sqrt(2);
// Största mått för en lockhalva i utskriftsläge (skrivbord 220 x 220 mm)
print_max_l = 180;
print_max_w = 210;

// Minsta godstjocklek mellan rundningen och lockskivans inre hörn
// (där skivans undersida möter sargens insida), räknad i snittet.
// Koordinater: x inåt från huvens utsida, z uppåt från skivans undersida.
// Rundningens medelpunkt ligger lid_edge_r innanför utsidan.
function edge_wall_min() =
    let(r = lid_edge_r,
        zc = lid_t - edge_arc_h,
        w = skirt_wall + skirt_cap_step,
        d = norm([w - r, -zc]),
        a = atan2(-zc, r - w))
    (a >= 0 && a <= 45) ? r - d
        : min(norm([w, -zc]), norm([w - edge_top_inset, -lid_t]));

// Minsta spalt mellan sargens insida och formens kant i hörnen. Formens
// hörnradie är en uppskattning, därför räknar kontrollen med halva radien.
function skirt_corner_gap() =
    let(r_i = skirt_corner_r - skirt_wall,
        r_p = (pan_opening_r + rim_overhang)/2,
        cx = skirt_inner_half_l - r_i, cy = skirt_inner_half_w - r_i,
        px = pan_body_l/2 - r_p, py = pan_body_w/2 - r_p)
    (px <= cx || py <= cy)
        ? min(skirt_inner_half_l - pan_body_l/2, skirt_inner_half_w - pan_body_w/2)
        : r_i - r_p - norm([px - cx, py - cy]);

// Kontroller av att hålen får plats. Avståndet mellan två hål
// räknas kant till kant.
aux_points = [fill_xy, float_xy];
// Avstånd från påfyllningshålets krage till öppningens framkant och
// till styrkanten. Öppningen ligger helt bakom framkanten, så avståndet
// i y är en säker underkant.
aux_rim_gap_insert = abs(aux_y - insert_y_front) - aux_rim_d/2;
aux_rim_gap_lip = (lip_inner_w - abs(aux_y)) - aux_rim_d/2;
module lid_checks() {
    assert(insert_seam_margin >= seam_reach + 2, "Öppningen ligger för nära skarven. Öka insert_seam_margin.");
    assert(insert_seam_margin + insert_w + 1 <= lip_inner_l, "Öppningen når ut i lockets styrkant på längden. Minska insert_w.");
    assert(insert_y_back + 1 <= lip_inner_w && insert_y_front - 1 >= -lip_inner_w, "Öppningen når ut i lockets styrkant på bredden. Minska insert_l.");
    assert(insert_r >= insert_seat_depth, "insert_r är för liten, sätets hörn blir inte koniska. Öka insert_r.");
    assert(aux_rim_gap_insert >= 1.5, str("Kragen på propp eller flottörhållare ligger för nära öppningen (", aux_rim_gap_insert, " mm). Minska aux_rim_w eller insert_l."));
    assert(aux_rim_gap_lip >= 1.5, str("Kragen på propp eller flottörhållare ligger för nära styrkanten (", aux_rim_gap_lip, " mm). Minska aux_rim_w."));
    for (a = aux_points) {
        assert(abs(a[0]) - aux_hole_d/2 >= seam_reach + 2, "Påfyllnings- eller flottörhålet ligger på skarven. Flytta det i sidled.");
        assert(abs(a[0]) + aux_hole_d/2 + 2 <= lip_inner_l && abs(a[1]) + aux_hole_d/2 + 2 <= lip_inner_w,
               "Påfyllnings- eller flottörhålet ligger utanför locket.");
    }
    assert(float_end_clearance > 0,
           str("Flottörbrytaren tar i formens botten (", float_end_clearance,
               " mm). Sätt float_drop till ett negativt värde för att höja den."));
    assert(aux_body_d - 2*aux_wall >= float_body_d + 2 || float_drop >= 0,
           "Flottören får inte plats i den upphöjda hållaren. Öka aux_hole_d.");
    if (lid_skirt) {
        assert(skirt_floor_gap >= 0.5 && skirt_h > lid_lip_depth + 5,
               "Sargen ska sluta minst 0,5 mm över bänkskivan. Ändra skirt_floor_gap.");
        assert(skirt_corner_r >= skirt_wall + 2, "skirt_corner_r är för liten för sargens godstjocklek.");
        assert(skirt_corner_gap() >= 0.5,
               "Sargens hörn är för runda och tar i formens hörn. Minska skirt_corner_r.");
        assert(tongue_w/2 + skirt_tongue_margin <= skirt_outer_w/2 - skirt_corner_r,
               "Stolpfotens tunga når ut i sargens hörn. Minska tongue_w eller skirt_corner_r.");
        assert(post_recess > skirt_wall, "post_recess är för liten, foten tar i sargens insida. Öka post_recess.");
        assert(skirt_cap_step >= 0 && skirt_cap_h >= edge_arc_h + 2 && skirt_cap_h <= skirt_h,
               "skirt_cap_h är för liten för lid_edge_r (huven ska rymma rundningen) eller högre än sargen.");
        assert(edge_wall_min() >= 1.4,
               str("Lockets rundade kant lämnar bara ", edge_wall_min(), " mm vägg vid inre hörnet. Minska lid_edge_r eller öka skirt_wall."));
        assert(skirt_outer_l/2 + skirt_cap_step + seam_reach <= print_max_l && skirt_outer_w + 2*skirt_cap_step <= print_max_w,
               str("Lockhalvan blir ", skirt_outer_l/2 + skirt_cap_step + seam_reach, " x ", skirt_outer_w + 2*skirt_cap_step,
                   " mm i utskriftsläge och får inte plats på ett 220 x 220 mm skrivbord (högst 180 x 210)."));
        echo(str("Lock med sarg: ", skirt_outer_l + 2*skirt_cap_step, " x ", skirt_outer_w + 2*skirt_cap_step, " mm utvändigt. Största halvan är ",
                 skirt_outer_l/2 + skirt_cap_step + seam_reach, " x ", skirt_outer_w + 2*skirt_cap_step, " x ", lid_t + skirt_h,
                 " mm i utskriftsläge. Sargen slutar ", skirt_floor_gap, " mm över bänkskivan. Vägg vid rundningen ",
                 edge_wall_min(), " mm."));
    }
    if (float_end_clearance < 2)
        echo(str("VARNING: flottörbrytarens underkant hamnar bara ", float_end_clearance,
                 " mm över formens botten. Mät brytaren och formen, eller höj den med negativt float_drop."));
    echo(str("Flottör: underkant ", float_end_clearance, " mm över formens botten, larm vid ungefär ",
             float_alarm_level, " mm vatten (uppskattning)."));
    echo(str("Insatsernas botten: ", pan_inner_depth + lid_t - insert_depth,
             " mm över formens botten."));
}

// Lockets ytterkontur och styrkantens kontur
module lid_outline() {
    rounded_rect(pan_opening_l + 2*lid_rim_overlap, pan_opening_w + 2*lid_rim_overlap,
                 pan_opening_r + lid_rim_overlap);
}
module lid_lip_outline() {
    rounded_rect(pan_opening_l - 2*lid_lip_clearance, pan_opening_w - 2*lid_lip_clearance,
                 pan_opening_r - lid_lip_clearance);
}

// Sargens yttre kontur (utan huven). grow > 0 gör den större.
module skirt_outer_2d(grow = 0) {
    rounded_rect(skirt_outer_l + 2*grow, skirt_outer_w + 2*grow, skirt_corner_r + grow);
}
// Sargens insida
module skirt_inner_2d() {
    rounded_rect(2*skirt_inner_half_l, 2*skirt_inner_half_w, skirt_corner_r - skirt_wall);
}

// Lockets hela yttre kropp som massiv form, från sargens underkant till
// översidan. Under huven är den lika stor som sargen, huven är
// skirt_cap_step större och rundas av upptill. Rundningen börjar
// 45 grader vid översidan (som ligger mot skrivbordet), så den skrivs ut
// utan stöd, och blir lodrät edge_arc_h under översidan. Huvens undersida
// är en vågrät avsats som vetter uppåt i utskriftsläget.
module lid_outer_solid() {
    z_step = lid_t - skirt_cap_h;
    n = 12;
    // Kroppen under huven
    translate([0, 0, -skirt_h]) linear_extrude(z_step + skirt_h + eps) skirt_outer_2d(0);
    // Huvens raka del
    translate([0, 0, z_step]) linear_extrude(lid_t - edge_arc_h - z_step + eps) skirt_outer_2d(skirt_cap_step);
    // Rundningen, i n steg
    for (i = [0:n - 1]) {
        a0 = 45*i/n;
        a1 = 45*(i + 1)/n;
        hull() {
            translate([0, 0, lid_t - edge_arc_h + lid_edge_r*sin(a0)])
                linear_extrude(eps) skirt_outer_2d(skirt_cap_step - lid_edge_r*(1 - cos(a0)));
            translate([0, 0, lid_t - edge_arc_h + lid_edge_r*sin(a1) - eps])
                linear_extrude(eps) skirt_outer_2d(skirt_cap_step - lid_edge_r*(1 - cos(a1)));
        }
    }
}

// Lockskivan, från undersidan (z = 0) till översidan. Med sarg har den
// huv och rundad överkant. Utan sarg är den en plan skiva.
module lid_deck() {
    if (lid_skirt)
        intersection() {
            lid_outer_solid();
            translate([-big/2, -big/2, 0]) cube([big, big, lid_t + 1]);
        }
    else linear_extrude(lid_t) lid_outline();
}

// Urtag i lockskiva och sarg för stolpfötternas rör och grepp. Urtaget
// börjar strax innanför formens ytterkant och är öppet utåt.
module lid_post_notches() {
    x_in = pan_body_l/2 + rim_edge_clearance - skirt_notch_clearance;
    len = skirt_outer_l/2 + skirt_cap_step + 1 - x_in;
    for (s = [-1, 1])
        translate([s > 0 ? x_in : -x_in - len, -skirt_notch_w/2, -skirt_h - 1])
            cube([len, skirt_notch_w, skirt_h + lid_t + 2]);
}

// Halva sargen: side = -1 ger allt till vänster om x0, side = 1 allt till höger
module skirt_half_space(side, x0) {
    len = skirt_outer_l/2 + skirt_cap_step + 1;
    translate([side > 0 ? x0 : x0 - len, -skirt_outer_w/2 - skirt_cap_step - 1, -skirt_h - 1])
        cube([len, skirt_outer_w + 2*skirt_cap_step + 2, skirt_h + 2]);
}

// Sargen: en vägg som hänger ner från lockskivans ytterkant. Den går
// upp till skivans undersida (z = 0).
module lid_skirt_wall() {
    // Underkanten lyfts över stolpfötternas tungor, om de når sargen
    tongue_cut_h = tongue_t + 1 - skirt_floor_gap;
    tongue_reaches = post_center_x + post_tube_hx + skirt_tongue_margin > skirt_inner_half_l;
    difference() {
        // convexity behövs för att förhandsvisningen ska rita väggen rätt
        intersection() {
            lid_outer_solid();
            translate([-big/2, -big/2, -skirt_h - 1]) cube([big, big, skirt_h + 1 + eps]);
        }
        translate([0, 0, -skirt_h - 1]) linear_extrude(skirt_h + 1 + 2*eps, convexity = 6) skirt_inner_2d();
        lid_post_notches();
        if (tongue_reaches && tongue_cut_h > 0)
            for (s = [-1, 1])
                translate([s > 0 ? skirt_inner_half_l - 1 : -skirt_inner_half_l - skirt_wall - skirt_cap_step - 1,
                           -tongue_w/2 - skirt_tongue_margin, -skirt_h - 1])
                    cube([skirt_wall + skirt_cap_step + 2, tongue_w + 2*skirt_tongue_margin, tongue_cut_h + 1]);
    }
}

// Området som hör till vänster halva, sett från sidan (XZ). Uppifrån:
// rakt ner, sedan 45 grader snett in under höger halva. Kilen kan
// skrivas ut utan stöd eftersom locket skrivs upp och ner.
module seam_left_region(shift = 0) {
    z0 = lid_t - seam_step;
    extrude_y(big) polygon([
        [-big, lid_t + 1],
        [shift, lid_t + 1],
        [shift, z0],
        [shift + seam_reach, z0 - seam_reach],
        [shift + seam_reach, -big],
        [-big, -big]
    ]);
}

// Höger öppning med snett säte. Origo är öppningens mitt, z = 0 är
// skivans undersida. Sätet lutar 45 grader (1 mm inåt per mm nedåt) från
// full kontur vid översidan till insert_seat_depth under den, och går sedan
// rakt ner. Konen börjar 1 mm över översidan så att snittet blir rent.
module seat_cutter() {
    top = lid_t + 1;
    bottom = lid_t - insert_seat_depth;
    hull() {
        translate([0, 0, top]) linear_extrude(eps) insert_opening_2d(1);
        translate([0, 0, bottom]) linear_extrude(eps) insert_opening_2d(-insert_seat_depth);
    }
    translate([0, 0, bottom - 1]) linear_extrude(1 + eps) insert_opening_2d(-insert_seat_depth);
}

// Sätesring: en vägg under skivan som följer sätet och är seat_ring_t
// tjock vinkelrätt mot det. Den lutar 45 grader inåt och skrivs ut utan
// stöd. Formen är hela konen utvidgad åt sidan, sätets hål skärs ur efteråt.
module seat_ring() {
    hull() {
        translate([0, 0, 0]) linear_extrude(eps) insert_opening_2d(-lid_t + seat_ring_h);
        translate([0, 0, -lid_rib_depth]) linear_extrude(eps) insert_opening_2d(-insert_seat_depth + seat_ring_h);
    }
}

// Styrklackar i höger öppning: en på framkanten och en på baksidan, i
// öppningens mitt. Varje klack fyller sätets triangel. Den är jäms med
// lockets översida, når ner till sätets nederkant och har en lodrät
// insida. Origo är öppningens mitt.
module seat_key_lugs() {
    d = insert_seat_depth;
    ov = 0.3;   // lite in i locket så att delarna hänger ihop
    for (s = [-1, 1])
        translate([0, s*insert_l/2, 0]) scale([1, -s, 1])
            extrude_x(insert_key_w) polygon([
                [-ov, lid_t], [d, lid_t], [d, lid_t - d], [d - ov, lid_t - d]
            ]);
}

// Gör något i båda öppningarna: höger och spegelbilden till vänster
module both_openings() {
    for (m = [0, 1]) mirror([m, 0, 0]) translate([insert_cx, insert_cy, 0]) children();
}

// Hela locket utan hål och utan delning. z = 0 är skivans undersida
// (flänsens översida), skivans översida ligger på z = lid_t.
module lid_solid() {
    // Skiva
    lid_deck();
    // Styrkant ner i formen
    translate([0, 0, -lid_lip_depth])
        linear_extrude(lid_lip_depth + eps) difference() {
            lid_lip_outline();
            offset(delta = -lid_lip_wall) lid_lip_outline();
        }
    // Ribbor och fogband på undersidan, innanför styrkanten
    intersection() {
        translate([0, 0, -lid_rib_depth])
            linear_extrude(lid_rib_depth + eps) lid_lip_outline();
        union() {
            // Fogband på båda sidor om skarven
            translate([-seam_band, -big/2, -lid_rib_depth])
                cube([seam_reach + fit_clearance + 2*seam_band, big, lid_rib_depth + eps]);
            // Sätesring runt varje öppning
            both_openings() seat_ring();
            // Ring runt påfyllnings- och flottörhålet
            for (a = aux_points)
                translate([a[0], a[1], -lid_rib_depth])
                    cylinder(d = aux_hole_d + 2*lid_lip_wall, h = lid_rib_depth + eps);
            // Ribba på längden genom påfyllnings- och flottörhålet
            translate([-big/2, aux_y - lid_lip_wall/2, -lid_rib_depth])
                cube([big, lid_lip_wall, lid_rib_depth + eps]);
        }
    }
    // Ribbor längs urtagets kanter. Skivan är en hylla här, utanför formen
    if (lid_skirt)
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx > 0 ? pan_body_l/2 + 0.5 : -skirt_inner_half_l - 1,
                       sy > 0 ? skirt_notch_w/2 : -skirt_notch_w/2 - lid_lip_wall, -lid_rib_depth])
                cube([skirt_inner_half_l - pan_body_l/2 + 0.5, lid_lip_wall, lid_rib_depth + eps]);
}

// Alla hål genom locket: öppningarna med säte samt påfyllnings- och
// flottörhålet. Överkanten på de runda hålen fasas, det ger propp och
// flottörhållare en sned yta att sitta mot.
module lid_holes() {
    module hole(d) {
        translate([0, 0, -lid_rib_depth - 1]) cylinder(d = d, h = lid_rib_depth + lid_t + 2);
        translate([0, 0, lid_t - hole_chamfer])
            cylinder(d1 = d, d2 = d + 2*hole_chamfer + 2*eps, h = hole_chamfer + eps);
    }
    both_openings() seat_cutter();
    for (a = aux_points) translate([a[0], a[1], 0]) hole(aux_hole_d);
}

// Locket med hål, urtag och klackar, före delningen
module lid_body() {
    difference() {
        lid_solid();
        lid_holes();
        if (lid_skirt) lid_post_notches();
    }
    both_openings() seat_key_lugs();
}

// Vänster och höger halva i bruksläge. Sargen delas rakt av vid
// skarven, i linje med skarven på lockets översida.
module lid_left() {
    intersection() {
        lid_body();
        seam_left_region(0);
    }
    if (lid_skirt)
        intersection() {
            lid_skirt_wall();
            skirt_half_space(-1, 0);
        }
}
module lid_right() {
    difference() {
        lid_body();
        seam_left_region(fit_clearance);
    }
    if (lid_skirt)
        intersection() {
            lid_skirt_wall();
            skirt_half_space(1, fit_clearance);
        }
}

// Påfyllningspropp: en grund kopp med utvikt krage. Lyft den i kragen.
module fill_plug() {
    z_top = lid_t + plug_drop;   // lockets översida räknat från proppens botten
    z_flare = z_top - (aux_hole_d + 2*hole_chamfer - aux_body_d)/2;
    flared_cup(aux_body_d, aux_body_d, aux_rim_d, z_flare, aux_wall, aux_wall);
}

// Flottörhållare. Brytarens gängade hals sitter i hålet i botten, med
// muttern på ovansidan (torra sidan).
//   float_drop >= 0: kopp som sänker brytaren, skrivs ut stående
//   float_drop < 0:  upphöjd hållare (hatt), skrivs ut med taket nedåt
// Modulen ritar hållaren i utskriftsläge.
module float_cup() {
    floor_t = 2.4;
    if (float_drop >= 0) {
        z_top = lid_t + float_drop;
        z_flare = max(floor_t - 0.4, z_top - (aux_hole_d + 2*hole_chamfer - aux_body_d)/2);
        difference() {
            flared_cup(aux_body_d, aux_body_d, aux_rim_d, z_flare, aux_wall, floor_t);
            translate([0, 0, -1]) cylinder(d = float_hole_d, h = floor_t + 2);
        }
    } else {
        rise = -float_drop;                 // monteringsytans höjd över lockets undersida
        shoulder = max(1.2, rise + floor_t - lid_t);  // den breda delens höjd, ovanför locket
        total = shoulder + lid_t + lid_rib_depth - 1;
        difference() {
            union() {
                cylinder(d = aux_rim_d, h = shoulder);
                cylinder(d = aux_body_d, h = total);
            }
            translate([0, 0, floor_t]) cylinder(d = aux_body_d - 2*aux_wall, h = total);
            translate([0, 0, -1]) cylinder(d = float_hole_d, h = floor_t + 2);
        }
    }
}

// Höjd från lockets undersida till flottörhållarens botten i bruksläge,
// används av sammanställningen
function float_cup_z() = float_drop >= 0 ? -float_drop : lid_t + max(1.2, -float_drop + 2.4 - lid_t);

// Vänd en lockhalva till utskriftsläge: översidan mot skrivbordet
module lid_print_orientation() {
    translate([0, 0, lid_t]) rotate([180, 0, 0]) children();
}

if (is_main_part) {
    lid_checks();
    if (lid_part == "left") lid_print_orientation() lid_left();
    else if (lid_part == "right") lid_print_orientation() lid_right();
    else if (lid_part == "plug") fill_plug();
    else if (lid_part == "float_cup") float_cup();
    else {
        color("gainsboro") lid_left();
        color("silver") lid_right();
    }
}
