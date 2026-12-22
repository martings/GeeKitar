// SPDX-License-Identifier: CERN-OHL-S-2.0
// GeeKitar prototype dimensions, millimetres. Measure before final printing.
akai = [310, 170, 35];
landingship = [115, 85];
akai_side_clearance = 7;        // nominal clearance on each side
rear_depth = 44;
outer_width = akai[0] + 2*akai_side_clearance;
outer_depth = akai[1] + 10 + rear_depth;
shell_front_height = 19;        // keyboard cradle underside at the front
shell_rear_height = 54;         // keyboard cradle underside at y=180
cradle_depth = akai[1] + 10;
deck_angle = atan((shell_rear_height-shell_front_height)/cradle_depth);
function deck_height(y) = shell_front_height +
    (shell_rear_height-shell_front_height)*y/cradle_depth;
rear_rise = 21;                 // raised display deck, above AKAI body edge
rear_top = shell_rear_height + rear_rise;
akai_body_height = 19;          // visual model only; verify on the real unit
retainer_gap = 0.4;            // vertical clearance over the AKAI upper edge
akai_usb_x = outer_width - 89; // left edge of the provisional rear-right passage
akai_usb_width = 42;
stop_depth = 3.5;
stop_height = 7;
guide_width = 5.5;
drop_offset = 2.1;  // measured along the inclined cradle
speaker_x = [55,outer_width-35];
midi_x = akai_usb_x+11.5;
midi_w = 21;
midi_length = 32;
midi_bolts = [midi_x-6,midi_x+6];
function frame_anchors(right) = right ? [outer_width-6,outer_width-95] : [10,95];
assert(akai_side_clearance > guide_width);
assert(drop_offset > stop_height*tan(deck_angle));
assert(stop_depth+drop_offset+akai[1] < 177);
assert(midi_x+midi_w/2 < speaker_x[1]-23);
assert(midi_x-midi_w/2 > outer_width-89);
wall = 3.2;
floor_thickness = 3.2;
deck_thickness = 4;
half_width = outer_width / 2;
fastener_clearance = 3.4;      // M3 through hole
insert_bore = 4.2;             // provisional M3 heat-set insert bore
insert_depth = 6;
side_fastener_clearance = 4.4; // M4 through hole
strap_button_clearance = 5.2;  // M5 metal button, through-bolted
printer_limit_xy = 260;
stack_height = 29; // estimated envelope including supports, from tray surface
stack_x = 26;
tray_y = 32; // clear both rows of cradle posts
port_setback = 5; // outside of rear wall to PCB edge
stack_y = outer_depth-port_setback-landingship[1];
board_tray = [18,120];
cable_tray = [29,33];
function mount_rows(right) = right ? [20,155] : [20,110];
board_mounts = [[5,5],[125,5],[4,90],[127,90]];
cable_mounts = [[5,5],[99,5],[5,61],[99,61]];
cover_x = [26,84,half_width-56,half_width+56,outer_width-62,outer_width-8];
side_bolts = [[35,16],[190,34]];
strap_bolts = [[19,13],[200,48]];
skin_bolts = [[9,6],[155,41],[215,8],[215,67]];
skin_t = 2.4;
inlay = 0.6;  // three colour layers at 0.2 mm, flush with the surface
speaker_d = 28;
speaker_h = 5.6;
speaker_gap = 0.8; // nominal compressed front gasket
speaker_pad = 0.6; // nominal compressed rear foam
speaker_seat = speaker_h + speaker_gap + speaker_pad;
speaker_pitch = 37;
assert(speaker_d+0.8 < 31 && speaker_d>=27);
red = "#FF293B";
stack_z = floor_thickness+3;
stack_clearance = deck_height(stack_y)-stack_z-stack_height;
cyan = "#29F2FA";
graphite = "#242E39";
rim = "#384857";
assert(stack_clearance >= 0, "Stack taller than available space");
assert(stack_y >= board_tray[1]+10 && stack_y+landingship[1] <= 220);

assert(outer_width - akai[0] >= 12);
assert(outer_depth - rear_depth >= akai[1] + 8);
assert(half_width <= printer_limit_xy && outer_depth <= printer_limit_xy);
