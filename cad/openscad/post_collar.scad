// =====================================================================
// OpenKoncis - Stolpkrage (skriv ut 2 st)
//
// Kragen glider ner över stolpen och täcker det av stolpfoten som
// sticker upp över locket: rörets topp och greppet med stödvingarna.
// Den vilar på lockets översida och har ett hål för stolpen.
// Baksidan är plan, mot kanten på sargen. De andra tre sidorna har en
// rundad fot, en kort rak kropp och en mjuk axel upp till en hals runt
// stolpen. Hålrummet har rakt tak över greppet och en snedställd
// takyta som lutar 45 grader in mot stolpens hål, så kragen skrivs ut
// stående på sin undersida utan stöd.
//
// Kragen sitter lös. När en lockhalva lyfts av följer kragen med upp
// längs stolpen. Origo är stolpens mitt, z = 0 är lockets översida,
// negativ x pekar mot formen.
//
// Utskrift: precis som den visas, undersidan mot skrivbordet. Inget stöd.
// =====================================================================

include <config.scad>

/* [Hidden] */
// Hålrummets mått för stolpfotens rör och grepp
boot_cav_xf = -post_offset + rim_edge_clearance - boot_clearance;   // mot formen
boot_cav_xb = post_tube_hx + boot_back_clearance;                   // utåt
boot_cav_y = max(post_tube_hy, hook_w/2) + boot_clearance;
boot_cav_h = post_h - lid_top_z + boot_roof_gap;                    // rörets topp över locket
// Takets stigning. Taket är hålrummets tvärsnitt krympt 45 grader, så alla
// ytor lutar minst 45 grader (även i hörnen). Det krymper tills hela den
// krympta ytan ligger inom stolpens hål, då finns inget plant tak kvar.
function boot_roof_ok(t) =
    let(x0 = boot_cav_xf + t, x1 = boot_cav_xb - t, y1 = boot_cav_y - t)
    x1 > x0 && y1 > 0 &&
    (post_is_rail ? (abs(x0) <= post_hx + 0.01 && x1 <= post_hx + 0.01 && y1 <= post_hy + 0.01)
                  : (norm([x0, y1]) <= post_hx && norm([x1, y1]) <= post_hx));
function boot_roof_rise() =
    min([for (t = [0.1:0.1:40]) if (boot_roof_ok(t)) t]);
boot_roof_t = boot_roof_rise();
// Takets topp, där den sneda ytan går ut i stolpens hål
boot_roof_top = boot_cav_h + boot_roof_t;
// Kragens plana baksida
boot_back = boot_cav_xb + boot_back_wall;
boot_neck_x = post_hx + boot_neck_wall;
boot_neck_y = post_hy + boot_neck_wall;
// Axeln börjar där hålrummets tak börjar
boot_shoulder_start = boot_cav_h;

// Kragens fot sett från insatsen: x för fotens framkant i lockets koordinater
boot_foot_x = post_center_x + boot_cav_xf - boot_wall - boot_flare;
boot_insert_gap = boot_foot_x - (insert_seam_margin + insert_w);

function smooth01(t) = let(u = min(1, max(0, t))) u*u*(3 - 2*u);
function lerp(a, b, t) = a + (b - a)*t;
// Hur mycket kragen är utvidgad av foten på höjden h över locket
function boot_o(h) = h <= boot_lip ? boot_flare
                   : h >= boot_lip + boot_flare ? 0
                   : let(c = 1 - (h - boot_lip)/boot_flare) boot_flare*(1 - sqrt(1 - c*c));
// Hur långt axeln har kommit mot halsen (0 till 1)
function boot_s(h) = smooth01((h - boot_shoulder_start)/(boot_neck_start - boot_shoulder_start));

// En tunn skiva av kragens yttre form på höjden h
module boot_slice(h) {
    o = boot_o(h);
    s = boot_s(h);
    xf = lerp(boot_cav_xf - boot_wall - o, -boot_neck_x, s);
    xb = lerp(boot_back + o, boot_neck_x, s);
    yh = lerp(boot_cav_y + boot_wall + o, boot_neck_y, s);
    r = lerp(boot_corner_r + o, boot_corner_r, s);
    translate([0, 0, h]) linear_extrude(eps) intersection() {
        translate([(xf + xb)/2, 0]) rounded_rect(xb - xf, 2*yh, r);
        // Baksidan är plan
        translate([-big, -big/2]) square([big + boot_back, big]);
    }
}

function boot_heights() =
    let(n_sh = ceil(boot_neck_start - boot_shoulder_start))
    concat(
        [0],
        [for (p = [0:7.5:90]) boot_lip + boot_flare*(1 - cos(p))],
        [for (i = [0:n_sh]) boot_shoulder_start + (boot_neck_start - boot_shoulder_start)*i/n_sh],
        [boot_h - 0.6]
    );

module boot_checks() {
    assert(boot_clearance >= 0.3 && boot_back_clearance >= 0.3 && boot_roof_gap >= 0.3,
           "Hålrummets spel runt stolpfoten måste vara minst 0,3 mm.");
    assert(boot_wall >= 1.4 && boot_back_wall >= 1.4 && boot_neck_wall >= 1.4,
           "Kragens väggar måste vara minst 1,4 mm.");
    assert(boot_lip + boot_flare < boot_shoulder_start,
           "Foten når upp i axeln. Minska boot_flare eller boot_lip.");
    assert(boot_shoulder_start < boot_neck_start && boot_neck_start < boot_h - 0.6,
           "boot_neck_start måste ligga mellan hålrummets tak och kragens överkant.");
    assert(boot_h >= boot_roof_top + 1.5,
           str("Kragen är för låg, hålrummets tak når ", boot_roof_top, " mm. Öka boot_h."));
    assert(boot_insert_gap >= 2,
           str("Kragens fot är bara ", boot_insert_gap, " mm från insatsens kant (minst 2). Minska boot_flare."));
    assert(boot_cav_y + boot_wall <= skirt_outer_w/2 - skirt_corner_r,
           "Kragen når ut i sargens hörn.");
    assert(post_center_x + boot_back <= skirt_outer_l/2 + skirt_cap_step - edge_top_inset - 1,
           "Kragens baksida ligger för nära lockets rundade kant.");
    echo(str("Stolpkrage: ", boot_back - (boot_cav_xf - boot_wall - boot_flare), " x ",
             2*(boot_cav_y + boot_wall + boot_flare), " x ", boot_h, " mm. Avstånd till insatsen ", boot_insert_gap, " mm."));
}
// Kragens yttre form som massiv kropp
module boot_outer() {
    heights = boot_heights();
    for (i = [0:len(heights) - 2])
        hull() {
            boot_slice(heights[i]);
            boot_slice(heights[i + 1]);
        }
    // Fasad överkant
    hull() {
        boot_slice(boot_h - 0.6);
        translate([0, 0, boot_h - eps]) linear_extrude(eps)
            rounded_rect(2*boot_neck_x - 1.2, 2*boot_neck_y - 1.2, 2.4);
    }
}

// Allt som tas bort ur kragen: hålrummet för stolpfoten och hålet för stolpen
module boot_void() {
    // Hålrum för rör och grepp. Taket lutar 45 grader in mot stolpens hål
    translate([boot_cav_xf, -boot_cav_y, -1])
        cube([boot_cav_xb - boot_cav_xf, 2*boot_cav_y, boot_cav_h + 1]);
    hull() {
        translate([boot_cav_xf, -boot_cav_y, boot_cav_h - eps])
            cube([boot_cav_xb - boot_cav_xf, 2*boot_cav_y, eps]);
        translate([boot_cav_xf + boot_roof_t, -(boot_cav_y - boot_roof_t), boot_roof_top])
            cube([boot_cav_xb - boot_cav_xf - 2*boot_roof_t, 2*(boot_cav_y - boot_roof_t), eps]);
    }
    // Hål för stolpen
    translate([0, 0, -1]) linear_extrude(boot_h + 2) post_hole_2d();
}

module post_collar() {
    difference() {
        boot_outer();
        boot_void();
    }
}

if (is_main_part) {
    boot_checks();
    post_collar();
}
