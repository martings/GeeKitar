// SPDX-License-Identifier: CERN-OHL-S-2.0
// Approximate visual stack only. Board outline comes from the owner.
// Component blocks illustrate occupied space, not a drilling template.
module geekbox_reference() {
    w=landingship[0]; d=landingship[1];
    assert(stack_height>19);
    color("#174553") translate([0,0,3]) cube([w,d,1.6]);
    for(x=[5,w-5],y=[5,d-5])
        color("#D8A958") translate([x,y,4.6]) cylinder(d=5,h=1.5);
    for(x=[19,82],y=[24,66])
        color("#BF9550") translate([x,y,4.6]) cylinder(d=5,h=8);
    color("#1A3039") translate([14,19,12.6]) cube([73,52,1.6]);
    color("#121A22") {
        translate([32,30,14.2]) cube([36,29,3]);
        for(i=[0:8]) translate([33+4*i,31,17.2]) cube([2,27,stack_height-17.2]);
        for(i=[0:6]) translate([96,13+7*i,4.6]) cube([11,4,3]);
        translate([11,9,4.6]) cube([59,4,4]);
    }
    color("#B7C5CE") {
        for(x=[16,38,60]) translate([x,d-15,4.6]) cube([15,15,12]);
        for(y=[25,46]) translate([0,y,4.6]) cube([12,14,7]);
    }
    color(cyan) translate([76,11,4.6]) cylinder(d=3,h=2);
}
