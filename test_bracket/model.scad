// Sample parametric test bracket for 3D printing
width = 40;
depth = 25;
height = 20;
thickness = 4;
hole_d = 5;

difference() {
    union() {
        cube([width, depth, thickness]);
        cube([thickness, depth, height]);
    }
    translate([width/2 + 4, depth/2, -1])
        cylinder(d=hole_d, h=thickness+2, $fn=32);
    translate([-1, depth/2, height/2 + 2])
        rotate([0, 90, 0])
            cylinder(d=hole_d, h=thickness+2, $fn=32);
}
