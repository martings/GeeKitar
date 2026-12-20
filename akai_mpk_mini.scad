// SPDX-License-Identifier: CERN-OHL-S-2.0
// Visual reference for the owner's all-black AKAI MPK mini mk3.
// Origin: front-left-bottom corner. X: keys left to right; Y: front to rear.
// Dimensions are driven by the measured envelope in config.scad.

module akai_rounded_plate(width, depth, height, radius=2) {
    hull()
        for (x=[radius, width-radius], y=[radius, depth-radius])
            translate([x,y,0]) cylinder(r=radius, h=height);
}

module akai_mpk_mini_body(size=[310,170,35]) {
    width = size[0];
    depth = size[1];
    // Tapered side wall follows the profile visible in the ruler photos.
    color("#111417") hull() {
        akai_rounded_plate(width,depth,3,3);
        translate([2,2,17]) akai_rounded_plate(width-4,depth-4,1,2);
    }
    // The keyboard well and slightly raised rear control panel.
    color("#080a0c")
        translate([3,3,18]) cube([width-6,87,0.8]);
    color("#1b1e20")
        translate([3,93,18]) cube([width-6,depth-96,0.8]);
    color("#090b0d")
        translate([3,90,18]) cube([width-6,3,1.5]);
}

module akai_mpk_mini_keys(size=[310,170,35]) {
    width = size[0];
    key_pitch = (width-8)/15;
    // This unit has black "white" keys, as shown in the owner's photos.
    for (i=[0:14])
        color("#20252a")
            translate([4+i*key_pitch,4,18.8])
                akai_rounded_plate(key_pitch-0.7,84,4.2,0.8);
    // 25 notes (C through C): two groups of five raised keys.
    for (i=[0,1,3,4,5,7,8,10,11,12])
        color("#08090b")
            translate([4+(i+1)*key_pitch-key_pitch*0.32,43,23])
                akai_rounded_plate(key_pitch*0.64,45,5.2,0.8);
}

module akai_mpk_mini_pads() {
    for (column=[0:3], row=[0:1])
        color("#202427")
            translate([57+column*32,103+row*32,18.8])
                akai_rounded_plate(27,26,4.5,2);
}

module akai_mpk_mini_knob() {
    color("#090b0d") cylinder(d=21,h=1.2);
    color("#15191c") translate([0,0,1.2]) cylinder(d=17.5,h=13.2);
    color("#202427")
        for (a=[0:30:330])
            rotate([0,0,a]) translate([8.2,0,1.5]) cylinder(d=1.4,h=12);
    color("#111417") translate([0,0,13.8]) cylinder(d=18,h=2.0);
    color("#90999d") translate([-0.45,3.5,15.8]) cube([0.9,4.6,0.2]);
}

module akai_mpk_mini_controls(size=[310,170,35]) {
    width = size[0];
    // Eight rubber pads: two rows of four.
    akai_mpk_mini_pads();
    // Eight rotary encoders: two rows of four.
    for (column=[0:3], row=[0:1])
        translate([203+column*28.5,107+row*25,18.8])
            akai_mpk_mini_knob();
    // Pitch/mod joystick at the left end.
    color("#090b0d") translate([24,155,18.8]) cylinder(d=23,h=2);
    color("#282c2e") translate([24,155,20.8]) cylinder(d1=8,d2=6,h=8);
    color("#111417") translate([24,155,28.8]) cylinder(d=17,h=5.5);
    // Transport, octave and pad-bank buttons.
    for (column=[0:1], row=[0:2])
        color("#101214")
            translate([11+column*23,101+row*14,18.8])
                akai_rounded_plate(19,11,3.5,1);
    color("#ff3445")
        for (column=[0:1], row=[0:2])
            translate([16+column*23,107+row*14,22.3])
                cube([9,0.7,0.2]);
    // OLED and four pad controls above the encoders, as on the black mk3.
    for (i=[0:3]) translate([231+i*18,150,18.8]) {
        color("#101214") akai_rounded_plate(14,9,3.5,1);
        color("#ff3445") translate([3,4,3.5]) cube([8,1.5,0.2]);
    }
    color("#050607")
        translate([190,148,18.8]) akai_rounded_plate(35,13,1.2,0.8);
    color("#658AAA") translate([194,151,20]) cube([27,7,0.15]);
    color("#E6FAFF") translate([196,153,20.15]) linear_extrude(0.1) text("BPM 120",size=2.6);
    // Shallow markings make the dark-on-dark controller legible in preview.
    color("#bdc2c3") {
        translate([9,94,18.8]) linear_extrude(0.12)
            text("AKAI",size=5.5,font="Liberation Sans:style=Bold");
        translate([33,94,18.8]) linear_extrude(0.12) text("MPK mini",size=5);
        for (i=[0:7]) translate([59+(i%4)*32,130+floor(i/4)*32,18.8])
            linear_extrude(0.12) text(str("PAD ",i+1),size=1.6);
    }
}

module akai_mpk_mini(size=[310,170,35]) {
    // Keep the photographed control proportions if the measured envelope changes.
    scale([size[0]/310,size[1]/170,size[2]/35]) {
        akai_mpk_mini_body();
        akai_mpk_mini_keys();
        akai_mpk_mini_controls();
    }
}
