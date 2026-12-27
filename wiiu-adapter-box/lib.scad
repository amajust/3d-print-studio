// Stackable enclosure for Nintendo Wii U AC adapter (WUP-002, brick ~170x66x40 mm)
//
// PARAMETRIK: ubah nilai di bagian "Primary" di bawah, atau override dari CLI:
//   openscad --backend=manifold -D cav_l=220 -D cav_w=95 -D cav_h=60 -o box.stl box.scad
// Semua turunan (shell, lid, lip, rail, groove, ventilasi, slot kabel) ikut menyesuaikan.
//
// Mode stacking:
//   stack_mode = "adaptive" -> rail/groove ikut ukuran (default; hanya varian sama yang stack)
//   stack_mode = "fixed"    -> rail/groove posisi tetap universal (semua varian bisa saling stack,
//                              butuh cav_l >= 180 dan cav_w >= 75)
//   CLI: openscad -D 'stack_mode="fixed"' -D cav_l=220 -D cav_w=100 -o box.stl box.scad

// ---- Primary: rongga dalam (mm) ----
cav_l = 180;   // panjang dalam (X)
cav_w = 75;    // lebar dalam (Y)
cav_h = 50;    // tinggi dalam (Z)

// ---- Stacking mode ----
stack_mode = "adaptive";   // "adaptive" (ikut ukuran) atau "fixed" (layout universal)

// ---- Shell ----
wall = 2.5;
floor_t = 2.5;
corner_r = 5;
cav_r = 3;

// ---- Cable exit ----
// Type C plug stands vertical, pins down: its LENGTH (35.3) runs along X toward
// the wall, its THICKNESS (13.7) fits the narrow slot width; it drops out through
// the floor slot (length fits the long slot direction).
cable_d = 26;       // round hole in end wall, tangent to floor
floor_slot_x = 40;  // along box length: plug long side 35.3 + clearance
floor_slot_y = 16;  // across box width: plug THICKNESS 13.7 + clearance

// ---- Stacking rails (3 rails; posisi & panjang mengikuti stack_mode) ----
rail_margin_x = 3.5;    // inset ujung rail dari dinding luar (adaptive)
rail_h = 3;
rail_top_w = 18;
rail_bot_w = 15;
rail_edge_gap = 1;      // jarak tepi atas rail luar ke dinding luar (adaptive)
stack_clear = 0.4;      // total clearance lebar groove terhadap rail_top_w
stack_end_clear = 0.2;  // total clearance panjang groove terhadap rail_len
groove_depth = 3.6;     // rail_h + 0.6 vertical clearance

// Layout universal untuk stack_mode="fixed" (sama dengan default std 180x75):
// rail y = -30/0/+30, rail luar panjang 178, rail tengah 105, vent lid 100.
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
vent_pitch = 20;            // target pitch horizontal slot di dinding panjang
vent_end_margin = 22.5;     // jarak pusat slot terdekat dari dinding ujung luar
vent_z_base = 27;           // pusat tinggi slot pada cav_h default (50)
vent_w = 4;
vent_h = 30;
lid_vent_end_margin = 42.5; // jarak ujung slot lid dari dinding ujung luar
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

// Guardrails: batas aman agar 3 rail, groove, ventilasi, dan slot kabel tetap valid.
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

// floor slots at both ends: cut through floor + end-wall bottom, connecting to
// the round wall hole so the vertical plug drops out underneath.
// In the end wall, open a 16mm-wide neck up to where the circle reaches 16mm
// width (junction_z) -> no protruding shelf/ledge at the hole bottom.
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
            // outer rails intact; center rail ends flush at floor slots (no thin fins)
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
    // box bawah: plate atas di z = box_h + lid_t; rail atas masuk groove (clearance 0.6)
    translate([0, 0, box_h + lid_t]) box();
}
