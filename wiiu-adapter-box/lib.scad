// Stackable enclosure for Nintendo Wii U AC adapter (WUP-002, brick ~170x66x40 mm)

cav_l = 180;
cav_w = 75;
cav_h = 50;

wall = 2.5;
floor_t = 2.5;
out_l = cav_l + 2 * wall;
out_w = cav_w + 2 * wall;
box_h = cav_h + floor_t;
corner_r = 5;
cav_r = 3;
// cable exit: round hole in end wall + floor slot connecting to it.
// Type C plug stands vertical, pins down: its LENGTH (35.3) runs along X toward
// the wall, its THICKNESS (13.7) fits the narrow slot width; it drops out through
// the floor slot (length fits the long slot direction).
cable_d = 26;       // round hole in end wall, tangent to floor
floor_slot_x = 40;  // along box length: plug long side 35.3 + clearance
floor_slot_y = 16;  // across box width: plug THICKNESS 13.7 + clearance

rail_y = [-30, 0, 30];
rail_len = 178;
rail_h = 3;
rail_top_w = 18;
rail_bot_w = 15;

lid_t = 6;
lip_h = 5;
lip_wall = 2;
lip_clear = 0.25;
stack_clear = 0.4;
groove_depth = 3.6;
plate_l = out_l + 2 * wall;
plate_w = out_w + 2 * wall;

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
            for (y = [-30, 30]) translate([0, y, 0]) rail(rail_len);
            translate([0, 0, 0]) rail(out_l - 2 * floor_slot_x);
        }
        translate([0, 0, floor_t]) rrect(cav_l, cav_w, box_h, cav_r);
        for (x = [-70 : 20 : 70])
            translate([x, 0, 27]) rotate([90, 0, 0])
                linear_extrude(height = out_w + 2, center = true) vslot(30, 4);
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
            translate([-rail_len/2 - 0.2, y - (rail_top_w + stack_clear)/2, lid_t - groove_depth])
                cube([rail_len + 0.4, rail_top_w + stack_clear, groove_depth + 1]);
        for (y = [-15, 15])
            translate([0, y, -1]) linear_extrude(height = lid_t + 2) hslot(100, 4);
    }
}

module closed_box() {
    box();
    translate([0, 0, box_h]) lid();
}

module stack() {
    closed_box();
    translate([0, 0, box_h + lid_t - groove_depth + rail_h]) box();
}
