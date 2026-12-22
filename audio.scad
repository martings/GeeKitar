// SPDX-License-Identifier: CERN-OHL-S-2.0
// Plate coordinates: back on the print bed; front (marked face) at z=h.
// Children: 2D outline with apertures, cyan mask, red mask.
module flat_plate(h) {
    if(panel_layer=="all" || panel_layer=="base") color("#172332")
        difference() {
            linear_extrude(h,convexity=20) children(0);
            translate([0,0,h-inlay]) linear_extrude(inlay+0.1,convexity=20)
                union() { children(1); children(2); }
        }
    for(i=[1,2]) if(panel_layer=="all" || panel_layer==(i==1?"cyan":"red"))
        color(i==1?cyan:red) translate([0,0,h-inlay])
            linear_extrude(inlay,convexity=20)
                intersection() { children(0); children(i); }
}
module plate_outline(w) {
    difference() {
        translate([2,2]) offset(r=2) square([w-4,40]);
        for(x=[4,w-4],y=[7,37]) translate([x,y]) circle(d=fastener_clearance);
    }
}

// Independent cap with front cable notch. Two screws stay clear of the plug.
module midi_plate() {
    flat_plate(3) {
        difference() {
            translate([1.5,1.5]) offset(r=1.5) square([19.5,41]);
            for(x=[5.25,17.25]) translate([x,37]) circle(d=fastener_clearance);
            hull() for(y=[-1,16]) translate([11.25,y]) circle(d=7);
        }
        union() {
            translate([11.25,26]) text("MIDI",size=4.5,font="Liberation Sans:style=Bold",
                                      halign="center",valign="center");
            for(x=[5,17.5]) trace([[x,4],[x,15]],1.3);
        }
        union() { for(x=[5,17.5]) translate([x,18]) circle(d=2.4); }
    }
}
module centre_plate() {
    module stripe() {
        trace([[10,16],[18,16],[25,23],[31,23]],1.5);
        trace([[10,22],[16,22],[23,29],[28,29]],1.1);
        translate([31,23]) circle(d=3);
    }
    flat_plate(3) {
        plate_outline(120);
        union() {
            stripe();
            if(marca!="") translate([60,23]) resize([45,0],auto=true)
                text(marca,size=10,font="OpenDyslexic:style=Bold",halign="center",valign="center");
        }
        translate([120,0]) mirror([1,0]) stripe();
    }
}

// The two M2.5 holes are independent of the four M3 service screws.
module audio_holes() {
    for(x=[-speaker_pitch/2,speaker_pitch/2]) translate([x,0]) circle(d=2.8);
}
module grille(right=false) {
    w=right ? 62 : 66;
    module face() {
        difference() {
            plate_outline(w);
            translate([w/2,22]) {
                audio_holes();
                // Radiused slots, minimum web 1.2 mm.
                for(i=[-4:4]) hull() for(s=[-1,1])
                    translate([i*2.65,s*sqrt(121-(i*2.65)*(i*2.65))]) circle(d=1.45,$fn=20);
            }
        }
    }
    module trim() {
        translate([w/2,22]) {
            for(a=[0,180]) rotate(a) {
                arc_path(14.4,12,158,1.35);
                trace([[17,7],[21,11],[24,11]],1.4);
                translate([17,7]) circle(d=2.6);
                for(x=[20,23]) trace([[x,-7],[x+2.5,-4.5]],1.2);
            }
        }
    }
    flat_plate(3) {
        face();
        union() { if(!right) trim(); }
        union() { if(right) mirror([1,0]) translate([-w,0]) trim(); }
    }
}

// Ø28 PUI AS02808MR-R. Open notch faces the back for the solder tabs.
module frame_profile() {
    difference() {
        union() {
            circle(d=31,$fn=96);
            for(s=[-1,1]) hull() {
                translate([s*12,0]) circle(d=10);
                translate([s*speaker_pitch/2,0]) circle(d=6.8);
            }
        }
        circle(d=speaker_d+0.8,$fn=96);
        translate([-6,10]) square([12,8]);
        audio_holes();
    }
}
module speaker_frame() {
    linear_extrude(speaker_seat) frame_profile();
}
module speaker_bridge() {
    linear_extrude(2) difference() {
        hull() for(x=[-speaker_pitch/2,speaker_pitch/2]) translate([x,0]) circle(d=7);
        audio_holes();
    }
}

module driver() {
    color("#83949F") difference() {
        translate([0,0,-2.1]) cylinder(d=speaker_d,h=2.1,$fn=72);
        translate([0,0,-1]) cylinder(d=25.4,h=1.1,$fn=72);
    }
    color("#0B121A") translate([0,0,-1]) cylinder(d=25.4,h=0.3,$fn=72);
    color("#495764") translate([0,0,-speaker_h]) cylinder(d=15.5,h=speaker_h-2.1);
    color("#B38B52") for(x=[-3,3]) translate([x-1.4,10,-3.6]) cube([2.8,3,1.5]);
}
module speaker_module(right=false,gap=0) {
    translate([0,0,gap*2]) grille(right);
    translate([right ? 31 : 33,22,0]) {
        color(rim) translate([0,0,-speaker_seat]) speaker_frame();
        translate([0,0,-speaker_gap-gap]) driver();
        color("#101619") translate([0,0,-speaker_gap+gap]) linear_extrude(speaker_gap)
            difference(){circle(d=27.8,$fn=72);circle(d=25.6,$fn=72);}
        color("#101619") translate([0,0,-speaker_seat-2*gap]) cylinder(d=6,h=speaker_pad);
        color(graphite) translate([0,0,-speaker_seat-2-3*gap]) speaker_bridge();
    }
}
module audio_detail() {
    speaker_module(false,10);
    translate([78,0,0]) speaker_module(true);
}

// A 260 x 240 mm working area, centred on a 270 mm bed. Same positions
// in every material export. The two grilles face their corresponding sides.
module print_layout(led=false) {
    translate([23,11,0]) {
        translate([224,0,0]) mirror([1,0,0]) skin_assembly(false,led,false);
        translate([0,79,0]) skin_assembly(true,led,false);
    }
    translate([5,169,0]) grille(false);
    translate([75,169,0]) centre_plate();
    translate([199,169,0]) grille(true);
    translate([145,218,0]) rotate([0,0,90]) midi_plate();
    if(panel_layer=="all" || panel_layer=="base") color(graphite)
        for(x=[34,236]) {
            translate([x,235,0]) speaker_frame();
            translate([x<135?76:182,235,0]) speaker_bridge();
        }
}
