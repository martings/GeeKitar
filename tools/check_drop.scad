// SPDX-License-Identifier: CERN-OHL-S-2.0
// Expected result: just the 1 mm witness cube. Rigid envelopes, no cable bend.
include <../config.scad>
use <../geekitar.scad>
include <../tron.scad>
include <../audio.scad>
panel_layer="base";
$fn=36;
eps=0.02;
translate([-10,-10,-10]) cube(1);

module structure() {
    for(r=[false,true]) {
        shell_half(r);
        translate([r ? outer_width : -6,0,0]) side_module(false,r);
        translate([0,0,shell_front_height]) rotate([deck_angle,0,0]) cradle_half(r);
        translate([0,0,rear_top]) rear_panel_half(r);
    }
}
// The controller starts 2.1 mm uphill, descends vertically, then slides to rest.
module footprint(offset, lift) {
    on_cradle(offset,lift) translate([0,eps,eps])
        cube([akai[0],akai[1]-2*eps,akai[2]]);
}
module keyboard_sweep() {
    hull() for(h=[0,90]) footprint(drop_offset,h);
    hull() for(t=[0,drop_offset]) footprint(t,0);
}
module plug_motion() {
    // Convex sweep deliberately overestimates the housing and flexible tail.
    hull() for(z=[0,65]) translate([0,13*cos(deck_angle),13*sin(deck_angle)+z]) midi_reference();
    hull() for(t=[0,13]) translate([0,t*cos(deck_angle),t*sin(deck_angle)]) midi_reference();
}
module closed_cap() {
    translate([midi_x-11.25,180,rear_top+deck_thickness]) midi_plate();
}
intersection() {
    union() {structure();closed_cap();}
    keyboard_sweep();
}
intersection() {
    plug_motion();
    union() {
        structure();
        translate([speaker_x[1]-31,180,rear_top+deck_thickness]) speaker_module(true);
    }
}
intersection() {
    closed_cap();
    midi_reference();
}
echo(angle=deck_angle, load_N_per_kg=9.81*sin(deck_angle),
    normal_N_per_kg=9.81*cos(deck_angle), sideways=akai_side_clearance-guide_width,
    drop_front_min=drop_offset-stop_height*tan(deck_angle),
    drop_back=177-stop_depth-drop_offset-akai[1]);
