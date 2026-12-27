// Wall-mounted toothpaste + toothbrush holder, adhesive mount (no screws).
// Print orientation: back plate flat on bed (z=0 face = adhesive surface).
// Mounted: +Y = up, +Z = out from wall. All features self-supporting.

plate_w = 170;      // X, horizontal when mounted
plate_h = 110;      // Y, vertical when mounted
plate_t = 4;
plate_r = 6;

brush_n = 3;
brush_slot_w = 14;  // handle diameter + clearance
brush_pitch = 21.5;
block_w = 65;
block_d = 50;       // Y depth
block_h = 40;       // Z height
slot_floor = 12;    // brush rest height above plate
drain_d = 5;

tube_d = 32;        // toothpaste tube diameter
tube_clear = 2;
trough_len = 80;
trough_wall = 3;

$fn = 64;

module rrect(l, w, h, r) {
    hull()
        for (x = [-l/2 + r, l/2 - r], y = [-w/2 + r, w/2 - r])
            translate([x, y, 0]) cylinder(h = h, r = r);
}

module plate() {
    translate([0, plate_h/2, 0]) rrect(plate_w, plate_h, plate_t, plate_r);
}

module brush_block() {
    bx0 = plate_w/2 - 10 - block_w;         // right side, 10mm margin
    by0 = plate_h - 5 - block_d;            // top area, 5mm margin
    difference() {
        translate([bx0 + block_w/2, by0 + block_d/2, plate_t])
            rrect(block_w, block_d, block_h, 4);
        for (i = [0 : brush_n - 1]) {
            cx = bx0 + block_w/2 + (i - (brush_n - 1)/2) * brush_pitch;
            // slot: open at +Y (top when mounted), closed bottom end
            translate([cx - brush_slot_w/2, by0 + 5, plate_t + slot_floor])
                cube([brush_slot_w, block_d, block_h]);
            // drain through floor + plate (drips forward when mounted)
            translate([cx, by0 + 10, -1])
                cylinder(h = plate_t + slot_floor + 2, d = drain_d);
        }
    }
}

module trough() {
    // half-pipe cradle, axis X, opening +Y (up when mounted)
    tx0 = -plate_w/2 + 5;
    ty_front = 48;
    tz = plate_t + (tube_d + tube_clear)/2;   // cradle center height
    r_in = (tube_d + tube_clear)/2;
    difference() {
        translate([tx0, ty_front - 20, plate_t])
            cube([trough_len, 20, r_in + 5]);
        translate([tx0 - 1, ty_front, tz]) rotate([0, 90, 0])
            cylinder(h = trough_len + 2, r = r_in);
        // drain slots through base + plate
        for (x = [tx0 + 20, tx0 + 60])
            translate([x - 2, ty_front - 10, -1]) cube([4, 8, tz - r_in + 6]);
    }
}

plate();
brush_block();
trough();
