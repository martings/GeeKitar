// SPDX-License-Identifier: CERN-OHL-S-2.0
// The STL must contain only the 1 mm witness cube, at (-10,-10,-10).
include <../config.scad>
use <../geekitar.scad>
include <../tron.scad>
include <../audio.scad>
panel_layer="all";
$fn=36;
translate([-10,-10,-10]) cube(1);
module speaker_allowance() {
    for(x=[55,outer_width-55]) translate([x,202,rear_top+deck_thickness]) {
        // Window clearance for the footprint and the two M2.5 nuts.
        translate([0,0,-speaker_seat]) speaker_frame();
        translate([0,0,-speaker_seat-2]) speaker_bridge();
        translate([0,0,-speaker_seat]) cylinder(d=speaker_d,h=speaker_seat);
        for(xb=[-speaker_pitch/2,speaker_pitch/2])
            translate([xb,0,-speaker_seat-5]) cylinder(d=6,h=3);
    }
}
intersection() {
    speaker_allowance();
    union() {
        for (r=[false,true]) {
            shell_half(r);
            translate([0,0,rear_top-0.001]) rear_panel_half(r);
        }
        translate([stack_x,stack_y,stack_z]) cube([landingship[0],landingship[1],stack_height]);
        // Example 14 x 12 mm cable corridor at the lower left of the USB window.
        translate([239,174,54]) cube([14,43,12]);
    }
}
