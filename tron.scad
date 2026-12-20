// SPDX-License-Identifier: CERN-OHL-S-2.0
// Local XY is depth/height. Positive local Z points out of the instrument.
module outside_face(right) {
    multmatrix([[0,0,right?1:-1,right?6:0],[1,0,0,0],[0,1,0,0],[0,0,0,1]]) children();
}

module vents() {
    for(x=[54:9:99]) hull()
        for(p=[[x,5.5],[x+3,10]]) translate(p) circle(d=3.2,$fn=16);
}

module side_openings(t,strap) {
    outside_face(false) translate([0,0,-t-1]) linear_extrude(t+2) {
        vents();
        for(p=side_bolts) translate(p) circle(d=side_fastener_clearance);
        if(strap) for(p=strap_bolts) translate(p) circle(d=strap_button_clearance);
    }
}

module outline() {
    polygon([[3,4],[6,1.6],[214,1.6],[222,9.6],[222,68],[217,73],
             [186,73],[182,69],[182,53],[177,51],[9,18.3],[3,12.3]]);
}
module keepouts(pad=0) {
    for(p=skin_bolts) translate(p) circle(d=2.9+2*pad);
    for(p=side_bolts) translate(p) circle(d=10+2*pad);
    for(p=strap_bolts) translate(p) circle(d=11+2*pad);
    offset(delta=pad) vents();
}
module light_pocket() {
    difference() {
        intersection() {
            offset(delta=-1.8) outline();
            translate([40,4]) square([180,67]);
        }
        keepouts(2.2);
    }
}
module trace(path,width=1.65) {
    for(i=[1:len(path)-1]) hull()
        for(j=[i-1,i]) translate(path[j]) circle(d=width,$fn=12);
}
module arc_path(r,start,end,w) {
    trace([for(i=[0:20]) [r*cos(start+(end-start)*i/20),r*sin(start+(end-start)*i/20)]],w);
}
module circuits(right) {
    // Separated strokes leave bridges in the backlit version.
    trace([[46,14],[58,14],[64,20],[84,24]],1.8);
    trace([[45,20],[64,24],[69,29],[110,37]],1.35);
    trace([[113,37.5],[139,42.5],[144,38],[158,38],[167,46],[177,46]],1.5);
    trace([[109,7],[147,7],[153,13],[167,13],[175,21],[192,21],[207,6]],2);
    trace([[141,11],[147,17],[163,17],[171,25],[179,25]],1.35);
    trace([[166,36],[174,36],[184,26],[196,26],[211,11]],1.6);
    trace([[169,41],[178,41],[182,37]],1.4);
    trace([[187,15],[194,8],[198,8]],1.4);
    for(x=[68:5:78]) trace([[x,15],[x+3,18]],1.4);
    if(!right) {
        translate([200,48]) {
            for(a=[10,130,250]) arc_path(14,a,a+94,2.2);
            for(a=[-35,145]) arc_path(9.8,a,a+136,1.4);
            for(a=[0:45:315]) rotate(a) translate([17,0]) circle(d=1.8,$fn=12);
        }
        trace([[116,12],[122,12],[129,19],[141,19]],1.3);
    } else {
        translate([200,48]) for(a=[0,120,240]) rotate(a) {
            trace([[-13,-10],[0,-10],[6,-4]],2.1);
            trace([[-13,-15],[2,-15],[5,-12]],1.4);
        }
        for(x=[114,120,126]) trace([[x,11],[x+4,16]],2);
    }
}
module mark(right) {
    translate([116,25.6]) rotate(10) scale([right?1:-1,1]) {
        if(marca!="") translate([0,1.2]) resize([53,0],auto=true)
            text(marca,size=10,font="OpenDyslexic:style=Bold",halign="center",valign="center");
    }
}
module graphic(right) {
    intersection() {
        offset(delta=-0.38) light_pocket();
        circuits(right);
    }
}
module diffuser() {
    // Trim the slivers isolated by the air slots and the rear screw boss.
    linear_extrude(0.6) difference() {
        offset(delta=-0.25) light_pocket();
        translate([50,0]) square([56,12.8]);
        translate([213,68]) square([10,6]);
    }
}
module skin_assembly(right,led,preview=true) {
    module artwork() {
        mark(right);
        if(!led) graphic(right);
    }
    flat_plate(skin_t) {
        difference() {
            outline();
            keepouts();
            if(led) graphic(right);
        }
        union() { if(!right) artwork(); }
        union() { if(right) artwork(); }
    }
    if(led && preview && show_diffuser) color(right?"#FF151D":"#10EAFF")
        translate([0,0,-0.6]) diffuser();
}
module sample_skins() {
    for(i=[0:1]) for(j=[0:1]) translate([i*238,j*86,0])
        translate([i?0:224,0,0]) scale([i?1:-1,1,1]) skin_assembly(i==1,j==0);
}
