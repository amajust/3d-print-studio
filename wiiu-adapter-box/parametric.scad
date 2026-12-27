// Wii U Adapter Box — self-contained browser / OpenSCAD Customizer version
//
// Open in browser (OpenSCAD WASM, no install):
//   https://openscad.app/#/gh/amajust/3d-print-studio/wiiu-adapter-box/parametric.scad
// Or in desktop OpenSCAD: Window > Customizer.
//
// Parameters below drive the same geometry as lib.scad (box/lid/model/stack).

/* [Ukuran Rongga Dalam (mm)] */
// Panjang dalam (X) — default 180, max ~235 agar muat bed 250
cav_l = 180; // [120:1:235]
// Lebar dalam (Y) — min 68 (adaptive), min 75 untuk mode fixed
cav_w = 75; // [68:1:140]
// Tinggi dalam (Z)
cav_h = 50; // [40:1:100]

/* [Stacking] */
// adaptive = rail ikut ukuran (stack dgn varian identik); fixed = rail universal (cross-size stack, butuh cav_l>=180 & cav_w>=75)
stack_mode = "adaptive"; // [adaptive, fixed]

/* [Render] */
// Bagian yang dirender (box = body cetak, lid = lid sudah dibalik, model = rakitan, stack = demo 2 tingkat)
part = "box"; // [box, lid, model, stack]

/* [Hidden] */
// ---- Shell ----
wall = 2.5;
floor_t = 2.5;
corner_r = 5;
cav_r = 3;

// ---- Cable exit ----
cable_d = 26;       // round hole in end wall, tangent to floor
floor_slot_x = 40;  // along box length: plug long side 35.3 + clearance
floor_slot_y = 16;  // across box width: plug THICKNESS 13.7 + clearance

// ---- Stacking rails ----
rail_margin_x = 3.5;
rail_h = 3;
rail_top_w = 18;
rail_bot_w = 15;
rail_edge_gap = 1;
stack_clear = 0.4;
stack_end_clear = 0.2;
groove_depth = 3.6;

// Layout universal untuk stack_mode="fixed" (sama dengan default 180x75)
fixed_rail_outer_y = 30;
fixed_rail_len = 178;
fixed_center_rail_len = 105;
fixed_lid_vent_len = 100;

// ---- Lid ----
lid_t = 6;
lip_h = 5;
lip_wall = 2;
lip_clear = 0.25;

// ---- Ventilation ----
vent_pitch = 20;
vent_end_margin = 22.5;
vent_z_base = 27;
vent_w = 4;
vent_h = 30;
lid_vent_end_margin = 42.5;
lid_vent_w = 4;

// ---- Derived ----
out_l = cav_l + 2 * wall;
out_w = cav_w + 2 * wall;
box_h = cav_h + floor_t;
plate_l = out_l + 2 * wall;
plate_w = out_w + 2 * wall;

rail_len = stack_mode == "fixed" ? fixed_rail_len : out_l - 2 * rail_margin_x;
rail_outer_y = stack_mode == "fixed" ? fixed_rail_outer_y
                                    : out_w / 2 - rail_top_w / 2 - rail_edge_gap;
rail_y = [-rail_outer_y, 0, rail_outer_y];
center_rail_len = stack_mode == "fixed" ? fixed_center_rail_len : out_l - 2 * floor_slot_x;

vent_span = out_l - 2 * vent_end_margin;
vent_n = max(1, floor(vent_span / vent_pitch + 1e-9) + 1);
vent_xs = [for (i = [0 : vent_n - 1]) vent_n == 1 ? 0 : -vent_span / 2 + i * vent_span / (vent_n - 1)];
vent_z = vent_z_base + (cav_h - 50) / 2;

lid_vent_len = stack_mode == "fixed" ? fixed_lid_vent_len : max(20, out_l - 2 * lid_vent_end_margin);
lid_vent_ys = [-rail_outer_y / 2, rail_outer_y / 2];

// Guardrails
assert(cav_w >= 68, "cav_w terlalu kecil: minimal 68 mm (3 rail + vent lid muat)");
assert(cav_l >= 120, "cav_l terlalu pendek: minimal 120 mm (slot kabel + rail tengah)");
assert(cav_h >= 40, "cav_h terlalu rendah: minimal 40 mm (vent samping 30 mm muat)");
assert(groove_depth > rail_h, "groove_depth harus lebih besar dari rail_h");
assert(stack_mode == "adaptive" || stack_mode == "fixed", "stack_mode harus adaptive atau fixed");
assert(stack_mode != "fixed" || (cav_l >= 180 && cav_w >= 75),
       "stack_mode fixed butuh cav_l minimal 180 dan cav_w minimal 75 (layout rail universal muat di dalam box)");

module rrect(l, w, h, r) {
    hull()
        for (x = [-l/2 + r, l/2 - r], y = [-w/2 + r, w/2 - r])
            translate([x, y, 0]) cylinder(h = h, r = r, $fn = 48);
}

module rail(len) {
    translate([-len/2, 0, 0]) rotate([90, 0, 90]) linear_extrude(height = len)
        polygon([[-rail_bot_w/2, -rail_h], [rail_bot_w/2, -rail_h],
                 [rail_top_w/2, 0], [-rail_top_w/2, 0]]);
}

module vslot(h, w) {
    hull() {
        translate([0, (h - w)/2]) circle(d = w, $fn = 24);
        translate([0, -(h - w)/2]) circle(d = w, $fn = 24);
    }
}

module hslot(l, w) {
    hull() {
        translate([(l - w)/2, 0]) circle(d = w, $fn = 24);
        translate([-(l - w)/2, 0]) circle(d = w, $fn = 24);
    }
}

// round hole in the end wall, tangent to the floor top
module cable_hole(d = 26) {
    translate([0, 0, floor_t + d/2]) rotate([0, -90, 0])
        linear_extrude(height = out_l + 2, center = true)
            circle(d = d, $fn = 48);
}

junction_z = floor_t + cable_d/2
           - sqrt((cable_d/2)*(cable_d/2) - (floor_slot_y/2)*(floor_slot_y/2)) + 0.05;
module floor_slots() {
    for (s = [-1, 1]) {
        translate([s * (out_l/2 - floor_slot_x/2 + 0.5), 0, (floor_t + 1 - 4)/2])
            cube([floor_slot_x + 1, floor_slot_y, floor_t + 1 + 4], center = true);
        translate([s * (out_l/2 - 1.25), 0, (junction_z - 4)/2])
            cube([4.5, floor_slot_y, junction_z + 4], center = true);
    }
}

module box() {
    difference() {
        union() {
            rrect(out_l, out_w, box_h, corner_r);
            for (y = [-rail_outer_y, rail_outer_y]) translate([0, y, 0]) rail(rail_len);
            translate([0, 0, 0]) rail(center_rail_len);
        }
        translate([0, 0, floor_t]) rrect(cav_l, cav_w, box_h, cav_r);
        for (x = vent_xs)
            translate([x, 0, vent_z]) rotate([90, 0, 0])
                linear_extrude(height = out_w + 2, center = true) vslot(vent_h, vent_w);
        floor_slots();
        cable_hole(cable_d);
    }
}

module lid() {
    difference() {
        union() {
            rrect(plate_l, plate_w, lid_t, corner_r);
            translate([0, 0, -lip_h])
                difference() {
                    rrect(cav_l - 2*lip_clear, cav_w - 2*lip_clear, lip_h, cav_r - lip_clear);
                    translate([0, 0, -1])
                        rrect(cav_l - 2*lip_clear - 2*lip_wall,
                              cav_w - 2*lip_clear - 2*lip_wall, lip_h + 2, 1);
                }
        }
        for (y = rail_y)
            translate([-rail_len/2 - stack_end_clear, y - (rail_top_w + stack_clear)/2, lid_t - groove_depth])
                cube([rail_len + 2*stack_end_clear, rail_top_w + stack_clear, groove_depth + 1]);
        for (y = lid_vent_ys)
            translate([0, y, -1]) linear_extrude(height = lid_t + 2) hslot(lid_vent_len, lid_vent_w);
    }
}

module closed_box() {
    box();
    translate([0, 0, box_h]) lid();
}

module stack() {
    closed_box();
    translate([0, 0, box_h + lid_t]) box();
}

// ---- Part dispatch ----
if (part == "box") {
    box();
} else if (part == "lid") {
    translate([0, 0, lid_t]) rotate([180, 0, 0]) lid();
} else if (part == "model") {
    closed_box();
} else if (part == "stack") {
    stack();
}
