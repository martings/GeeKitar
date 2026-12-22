// SPDX-License-Identifier: CERN-OHL-S-2.0
// GeeKitar v0.5 mechanical prototype. Units: mm.
// Set part in the Customizer or with -D 'part="shell_left"'.
include <config.scad>;
use <akai_mpk_mini.scad>;
use <cyberwatch/tron/OpenDyslexic-Bold.otf>

part = "assembly";
show_akai = true; // Visual reference only; not an STL print part.
show_geekbox = true;
marca = "Megas";
led_panels = false; // true: perforated circuit skins
show_diffuser = true;
show_skins = true;
panel_layer = "all"; // [all,base,cyan,red]
show_speakers = true;
brand_cover = true;
include <tron.scad>
include <audio.scad>
$fn = 36;

module screw_hole(d, length) { cylinder(d=d, h=length, center=true); }

module sloped_wall(x, width, y0, y1, h0, h1) {
    // Hull of thin end sections produces a planar ramp, printable as one wall.
    hull() {
        translate([x,y0,0]) cube([width,0.1,h0]);
        translate([x,y1-0.1,0]) cube([width,0.1,h1]);
    }
}

module cradle_post(x,y) {
    // Trim the post to the same plane as the rotated keyboard cradle.
    intersection() {
        translate([x,y,floor_thickness])
            cylinder(d=12,h=deck_height(y+6)-floor_thickness);
        sloped_wall(x-6,12,y-6,y+6,deck_height(y-6),deck_height(y+6));
    }
}

module shell_half(right=false) {
    x0 = right ? half_width : 0;
    difference() {
        union() {
            translate([x0,0,0]) cube([half_width,outer_depth,floor_thickness]);
            translate([x0,0,0]) cube([half_width,wall,shell_front_height]);
            translate([x0,outer_depth-wall,0]) cube([half_width,wall,rear_top]);
            sloped_wall(right ? outer_width-wall : 0,wall,0,cradle_depth,
                        shell_front_height,shell_rear_height);
            // The rear deck rises above the MIDI controller's top surface.
            translate([x0,cradle_depth,shell_rear_height])
                cube([half_width,wall,rear_rise]);
            // Support the bulkhead on both sides of the split and USB cut.
            // Keep the lower bay open for cables.
            for (x=right ? [half_width,akai_usb_x-5,akai_usb_x+akai_usb_width] : [half_width-5])
                translate([x,cradle_depth,floor_thickness])
                    cube([5,wall,shell_rear_height-floor_thickness]);
            translate([right ? outer_width-wall : 0,cradle_depth,0])
                cube([wall,rear_depth,rear_top]);
            // Removable keyboard cradle supports.
            for (lx=[25,half_width-25], y=mount_rows(right))
                cradle_post(x0+lx,y);
            // Supports for interchangeable rear deck halves.
            translate([right ? outer_width-6 : 10,201,floor_thickness])
                cylinder(d=right ? 11 : 12,h=rear_top-floor_thickness);
            // A high bridge frees the full PCB footprint below the rear deck.
            translate([(right ? outer_width-95 : 95)-6,cradle_depth,59])
                cube([12,rear_depth,rear_top-59]);
        }
        // Screw holes for the keyboard cradle and rear deck.
        for (lx=[25,half_width-25], y=mount_rows(right))
            translate([x0+lx,y,deck_height(y)])
                rotate([deck_angle,0,0])
                    translate([0,0,-insert_depth/2]) screw_hole(insert_bore,insert_depth+0.2);
        for (anchor=frame_anchors(right))
            translate([anchor,201,rear_top-insert_depth/2])
                screw_hole(insert_bore,insert_depth+0.2);
        // Underside joiner bars cross the central seam.
        for (y=[18,outer_depth-18])
            translate([half_width+(right ? 1 : -1)*(y==18 ? 16 : 8),y,floor_thickness/2])
                screw_hole(fastener_clearance,floor_thickness+2);
        // Rear USB access and independent service opening for the right bay.
        translate([19,outer_depth-wall-1,7]) cube([125,wall+2,34]);
        translate([175,outer_depth-wall-1,10]) cube([120,wall+2,34]);
        // Passage from the AKAI rear-right USB port into the raised rear bay.
        translate([akai_usb_x,cradle_depth,shell_rear_height-1])
            cube([akai_usb_width,wall+2,rear_rise+2]);
        translate([right ? outer_width-wall : 0,0,0]) { side_openings(wall,true); translate([-1,130,14]) rotate([0,90,0]) cylinder(d=6,h=wall+2); }
        if(right) {
            for (lx=[5,140], y=[5,110])
                translate([outer_width-153+lx,tray_y+y,floor_thickness/2])
                    screw_hole(fastener_clearance,floor_thickness+2);
        } else {
            for(p=board_mounts) translate([board_tray[0]+p[0],board_tray[1]+p[1],1.6])
                screw_hole(fastener_clearance,6);
            for(p=cable_mounts) translate([cable_tray[0]+p[0],cable_tray[1]+p[1],1.6])
                screw_hole(fastener_clearance,6);
        }
        for(x=[170,300],z=[6,48]) translate([x,outer_depth-wall/2,z])
            rotate([90,0,0]) screw_hole(fastener_clearance,wall+3);
    }
}

module cradle_half(right=false) {
    x0 = right ? half_width : 0;
    difference() {
        union() {
            translate([x0,0,0]) cube([half_width,16,deck_thickness]);
            for (y=[14,68,106,149,166])
                translate([x0,y,0]) cube([half_width,12,deck_thickness]);
            translate([x0,0,0]) cube([12,180,deck_thickness]);
            translate([x0+half_width-12,0,0]) cube([12,180,deck_thickness]);
            // Low perimeter lips sit outside the nominal AKAI footprint.
            translate([right ? outer_width-guide_width : 0,0,deck_thickness]) cube([guide_width,180,6]);
            // The two stops bear on the fixed front rail, below the moving keys.
            translate([right ? outer_width-82 : 22,0,deck_thickness])
                rotate([90,0,90]) linear_extrude(60)
                    polygon([[0,0],[stop_depth,0],[stop_depth,stop_height-1],
                             [stop_depth-1,stop_height],[1,stop_height],[0,stop_height-1]]);
            translate([x0,177,deck_thickness]) cube([half_width,3,6]);
        }
        for (lx=[25,half_width-25], y=mount_rows(right))
            translate([x0+lx,y/cos(deck_angle),deck_thickness/2]) {
                screw_hole(fastener_clearance,deck_thickness+2);
                // Flush M3 head, clear of the controller bottom.
                cylinder(d1=fastener_clearance,d2=7.6,h=2.1);
            }
        // Leave a cable path at the back, near the centre seam.
        translate([right ? half_width+6 : half_width-28,162,-1])
            cube([22,20,deck_thickness+2]);
        if (right)
            translate([akai_usb_x,166,-1])
                cube([akai_usb_width,14,deck_thickness+8]);
    }
}

cover_points = concat([for(x=cover_x,y=[187,217]) [x,y]],
                      [for(x=midi_bolts) [x,217]]);
module rear_panel_half(right=false) {
    x0 = right ? half_width : 0;
    intersection() {
        difference() {
            union() {
                translate([0,180,0]) cube([outer_width,rear_depth,deck_thickness]);
                for(pos=cover_points)
                    translate([pos.x,pos.y,-4]) cylinder(d=7.4,h=4.2);
            }
            // Clear openings for the removable centre plate and speaker modules.
            translate([half_width-50,186,-1]) cube([100,32,deck_thickness+2]);
            for (x=speaker_x) translate([x-23,186,-1]) cube([46,32,deck_thickness+2]);
            // Open toward the keyboard so a plug can be inserted before closing.
            translate([midi_x-midi_w/2,cradle_depth-1,-1])
                cube([midi_w,midi_length+1,deck_thickness+2]);
            for (pos=cover_points)
                translate([pos.x,pos.y,0]) screw_hole(insert_bore,10);
            for (anchor=frame_anchors(right))
                translate([anchor,201,deck_thickness/2])
                    screw_hole(fastener_clearance,deck_thickness+2);
        }
        translate([x0,180,-5]) cube([half_width,rear_depth,deck_thickness+6]);
    }
}

module display_blank() {
    difference() {
        cube([120,44,3]);
        for (x=[4,116], y=[7,37])
            translate([x,y,1.5]) screw_hole(fastener_clearance,5);
    }
}

module speaker_blank(right=false) {
    w=right ? 62 : 66;
    difference() {
        cube([w,44,3]);
        for (x=[4,w-4], y=[7,37])
            translate([x,y,1.5]) screw_hole(fastener_clearance,5);
        // Blind grille pattern; the provisional covers remain solid.
        for (x=[13:5:53])
            hull() for (y=[-1,1])
                translate([x,22+y*(13-abs(x-33)*0.28),2]) cylinder(d=2.6,h=2);
    }
}

module seam_joiner(rear=false) {
    difference() {
        cube([52,18,4],center=true);
        for (x=rear ? [-8,8] : [-16,16]) translate([x,0,0]) screw_hole(fastener_clearance,6);
    }
}

module side_module(strap=false, right=false) {
    // Print flat on its outside face. Two M4 bolts pass into the side wall.
    difference() {
        union() {
            sloped_wall(0,6,0,cradle_depth,shell_front_height,shell_rear_height);
            translate([0,cradle_depth,0]) cube([6,rear_depth,rear_top]);
            // Retainers catch only the narrow top edge of the AKAI enclosure.
            // Their exact height and contact must be checked with the real unit.
            if(strap) for (y=[30,145]) {
                hull() {
                    for (yy=[y,y+23.9])
                        translate([right ? 0 : 3,yy,deck_height(yy)])
                            cube([3,0.1,deck_thickness+akai_body_height+retainer_gap]);
                }
                hull() {
                    for (yy=[y,y+23.9])
                        translate([right ? -10.5 : 3,yy,
                                   deck_height(yy)+deck_thickness+akai_body_height+retainer_gap])
                            cube([13.5,0.1,3]);
                }
            }
            if (!strap) {
                // Uniform feet: the keyboard slope is built into the shell.
                translate([right ? -6 : 0,8,-6]) cube([12,outer_depth-16,6]);
            }
        }
        side_openings(6,strap);
        outside_face(right) {
            for(p=skin_bolts) translate([p[0],p[1],-5.2]) cylinder(d=2.1,h=6);
            translate([0,0,-4.6]) linear_extrude(5) light_pocket();
            translate([130,14,-7]) cylinder(d=5,h=9);
        }
    }
}

module io_blank() {
    difference() {
        cube([140,52,3]);
        for (x=[5,135], y=[5,47]) translate([x,y,1.5]) screw_hole(fastener_clearance,5);
    }
}

module insert_coupon() {
    difference() {
        cube([42,14,8]);
        for (i=[0:3])
            translate([6+i*10,7,4]) screw_hole(insert_bore-0.3+i*0.2,10);
    }
}

module retainer_coupon() {
    // Short section of the left strap side for checking the AKAI edge.
    // Leave material beyond the vent at y=60 to avoid a zero-width end face.
    translate([0,-27.5,0]) intersection() {
        side_module(true,false);
        translate([-1,27.5,-1]) cube([20,34,92]);
    }
}

module landingship_tray() {
    difference() {
        union() {
            cube([130,100,3]);
            for (x=[9,119]) translate([x,15,3]) cube([3,82,3]);
            for (x=[5,124]) translate([x,10,3]) cube([4,3,7]);
        }
        for(p=board_mounts) translate([p[0],p[1],1.5]) screw_hole(fastener_clearance,5);
        for (x=[14,110], y=[23,71]) translate([x,y,-1]) cube([4,13,5]);
        for (x=[22:14:100]) translate([x,29,-1]) cube([7,49,5]);
    }
}

module cable_shelf() {
    difference() {
        union() {
            cube([104,66,2.4]);
            for (x=[0,102],y=[8,42]) translate([x,y,2.4]) cube([2,16,9]);
            for (y=[0,64], x=[13,71]) translate([x,y,2.4]) cube([20,2,9]);
            for (x=[32,70]) translate([x,21,2.4]) cube([2,24,7]);
        }
        for(p=cable_mounts) translate([p[0],p[1],1]) screw_hole(fastener_clearance,5);
        for (x=[9,24,42,57,80,94], y=[14,44])
            translate([x,y,-1]) cube([3,9,5]);
    }
}

module powerbank_tray() {
    // Universal strapped shelf; replace once a specific power bank is chosen.
    difference() {
        union() {
            cube([145,115,3]);
            for (x=[0,142]) translate([x,0,3]) cube([3,115,8]);
        }
        for (x=[5,140], y=[5,110])
            translate([x,y,1.5]) screw_hole(fastener_clearance,5);
        for (x=[22,115], y=[20,90])
            translate([x,y,-1]) cube([8,5,5]); // hook-and-loop strap paths
    }
}

include <megas.scad>

module on_cradle(shift=0,lift=0) {
    translate([0,0,shell_front_height+lift]) rotate([deck_angle,0,0])
        translate([akai_side_clearance,stop_depth+shift,deck_thickness]) children();
}

// Compact right-angle USB-B housing, a sizing reference only. Cable turns down.
module midi_reference() {
    on_cradle() translate([midi_x-akai_side_clearance,akai[1],10]) {
        color("#B8CCDC") translate([-5.5,0,-5]) cube([11,4,10]);
        color("#0B121A") translate([-7,4,-6]) cube([14,18,12]);
        color(cyan) translate([-5,10,6]) cube([10,2,0.5]);
        color("#242E39") translate([0,17,-34]) cylinder(d=5,h=28);
    }
}

module assembly(strap=false, spread=0, inside=false, service=false, drop=false, midi=false) {
    for(right=[false,true]) {
        sign_x=right ? 1 : -1;
        color(graphite) translate([sign_x*16*spread,0,0]) shell_half(right);
        translate([(right ? outer_width : -6)+sign_x*69*spread,0,0]) {
            color(graphite) side_module(strap,right);
            if(show_skins) translate([sign_x*22*spread,0,0]) outside_face(right)
                skin_assembly(right,led_panels);
        }
        if(!inside) {
            color("#435362") translate([sign_x*18*spread,0,shell_front_height+93*spread])
                rotate([deck_angle,0,0]) cradle_half(right);
            color(rim) translate([sign_x*12*spread,0,rear_top+135*spread]) rear_panel_half(right);
            translate([right ? speaker_x[1]-31 : 22,180,rear_top+deck_thickness+185*spread+(service ? 55 : 0)])
                if (show_speakers) speaker_module(right);
                else color(graphite) speaker_blank(right);
        }
    }
    if(!inside) translate([midi_x-11.25,180,rear_top+deck_thickness+185*spread+(service ? 55 : (midi ? 38 : 0))])
        midi_plate();
    if(midi) midi_reference();
    if(!inside) translate([half_width-60,180,rear_top+deck_thickness+185*spread+(service ? 55 : 0)])
        if(brand_cover) centre_plate();
        else color(graphite) display_blank();
    color("#526473") {
        translate([board_tray[0],board_tray[1],floor_thickness+42*spread]) landingship_tray();
        translate([cable_tray[0],cable_tray[1],floor_thickness+42*spread]) cable_shelf();
        translate([outer_width-153,tray_y,floor_thickness+42*spread]) powerbank_tray();
    }
    if(show_geekbox) translate([stack_x,stack_y,stack_z+66*spread]) geekbox_reference();
    for (y=[18,outer_depth-18]) color(rim)
        translate([half_width,y,-2-85*spread]) seam_joiner(y!=18);
    if (show_akai && !inside)
        on_cradle(drop ? drop_offset : 0,167*spread+(drop ? 54 : 0))
                akai_mpk_mini(akai);
}

if (part=="assembly") assembly();
else if (part=="drop") assembly(drop=true);
else if (part=="midi") assembly(midi=true);
else if (part=="midi_plate") midi_plate();
else if (part=="midi_gauge") {
    // Align right edge with the right edge of the keyboard itself.
    w = akai_side_clearance+akai[0]-midi_x + midi_w/2+4;
    difference() {
        cube([w,midi_length+5,2]);
        translate([4,-1,-1]) cube([midi_w,midi_length+1,4]);
        translate([30,-1,-1]) cube([w-35,midi_length-3,4]);
    }
}
else if (part=="speaker_blank_right") speaker_blank(true);
else if (part=="stop_coupon") intersection() {
    cradle_half(false);
    translate([35,-1,-1]) cube([34,24,14]);
}
else if (part=="flat" || part=="flat_led") print_layout(part=="flat_led");
else if (part=="centre") centre_plate();
else if (part=="grille_left" || part=="grille_right") grille(part=="grille_right");
else if (part=="speaker_seat") speaker_frame();
else if (part=="speaker_bridge") speaker_bridge();
else if (part=="audio") audio_detail();
else if (part=="assembly_strap") assembly(true);
else if (part=="exploded") assembly(spread=1);
else if (part=="interior") assembly(inside=true);
else if (part=="geekbox") geekbox_reference();
else if (part=="seam_rear") seam_joiner(true);
else if (part=="cable_tray") cable_shelf();
else if (part=="skin_left") translate([224,0,0]) mirror([1,0,0]) skin_assembly(false,false);
else if (part=="skin_right") skin_assembly(true,false);
else if (part=="led_left") translate([224,0,0]) mirror([1,0,0]) skin_assembly(false,true,false);
else if (part=="led_right") skin_assembly(true,true,false);
else if (part=="diffuser") diffuser();
else if (part=="skins") sample_skins();
else if (part=="service") assembly(service=true);
else if (part=="akai") akai_mpk_mini(akai);
else if (part=="shell_left") shell_half(false);
else if (part=="shell_right") shell_half(true);
else if (part=="cradle_left") cradle_half(false);
else if (part=="cradle_right") cradle_half(true);
else if (part=="rear_left") rear_panel_half(false);
else if (part=="rear_right") rear_panel_half(true);
else if (part=="display_blank") display_blank();
else if (part=="speaker_blank") speaker_blank();
else if (part=="seam_joiner") seam_joiner();
else if (part=="desk_side") side_module(false,false);
else if (part=="desk_side_right") side_module(false,true);
else if (part=="strap_side") side_module(true,false);
else if (part=="strap_side_right") side_module(true,true);
else if (part=="io_blank") io_blank();
else if (part=="landingship_tray") landingship_tray();
else if (part=="powerbank_tray") powerbank_tray();
else if (part=="insert_coupon") insert_coupon();
else if (part=="retainer_coupon") retainer_coupon();
else assert(false, str("Unknown part: ",part));
