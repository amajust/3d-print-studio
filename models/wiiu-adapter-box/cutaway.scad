// Cutaway demo: setengah box dipotong supaya terlihat rongga dalam,
// lantai, dan bukaan busur kabel di dinding ujung (bukan part cetak)
include <lib.scad>

difference() {
    box();
    translate([-150, 0, -10]) cube([300, 100, 100]);
}