// Berkey fill controller: screwless snap fit enclosure for the rev G board
// (130 x 80 mm). OpenSCAD 2021.01 or newer.
//
// Replaces the earlier FreeCAD macro (history/BerkeyEnclosure.FCMacro).
// 4 Nov 2026: first print good but a bit fragile. Walls and lid 1.6 -> 2.0.
// 7 Nov 2026: J9 (VALVE+SOL) hole M12 -> M16, same as the probe holes.
//
// Board coordinates follow history/NETLIST.md section 3: mm from the board's bottom left
// corner, X right, Y up, EasyEDA top view. World origin is the outside
// bottom left corner of the base. All field cables leave through the top
// (cable side) wall, DC2 through the right wall.
//
// Concept: 2.0 mm walls and lid, 1.6 floor, lid flush in a rebate, four flexing arms with
// hooks that click into windows in the walls (push a hook in through its
// window with a small screwdriver to release), pegs through the board's
// mounting holes, columns on the lid press the board down. No screws.
//
// Parts: set PART below, or on the command line:
//   openscad -D 'PART="base"' -o Berkey_base.stl BerkeyEnclosure.scad
// Values marked EST are estimates, not measurements.

PART = "assembly"; // [assembly, exploded, base, lid, lid_print, plate, board]
// Check parts used by check_enclosure.py: chk_item (with ITEM), chk_flex,
// chk_nut (with ITEM), chk_columns, chk_pcb

ITEM = 0;

// ---------------------------------------------------------------- BOARD

PCB_W = 130.0;
PCB_D = 80.0;
PCB_T = 1.6;
PCB_HOLES = [[4, 4], [126, 4], [4, 76], [126, 76]];
PCB_HOLE_D = 3.0;             // measured 30 Oct 2026

ESP32_H = 16.5;               // measured; tallest part, sets the height
JACK_Y = 16.65;               // DC2 barrel axis, board Y (NETLIST)
JACK_Z_ABOVE_PCB = 6.5;       // DC2 hole centre above board top, measured

// Leads and solder under the board. EST: the old macro noted "about 3".
// Must stay below STANDOFF_H; trim leads if needed.
BOTTOM_PROTRUSION = 2.5;

// Stand-in boxes for the collision check and the mockup:
// [name, x0, y0, x1, y1, height above board top, estimated?]
// Positions from NETLIST.md section 3. Heights: ESP32 and LM2596
// measured; the rest EST.
BOARD_PARTS = [
    ["ESP32 DevKit",   8.5,   0.0,  36.9, 52.0,  16.5, 0],
    ["LM2596",        41.0,  12.0,  84.0, 33.0,  14.0, 0],
    ["DC2 jack",     115.5,  12.15, 130.0, 21.15, 11.0, 1],
    ["J2",             9.7,  66.0,  29.7, 76.0,  10.0, 1],
    ["J3",            33.0,  66.0,  53.0, 76.0,  10.0, 1],
    ["J4",            56.0,  66.0,  71.0, 76.0,  10.0, 1],
    ["J5",            77.0,  66.0,  87.0, 76.0,  10.0, 1],
    ["J9",           106.0,  66.0, 121.0, 76.0,  10.0, 1],
    ["K1",           104.0,  30.25, 123.0, 45.75, 15.5, 1],
    ["K2",           104.0,  48.25, 123.0, 63.75, 15.5, 1],
    ["C4 470uF",      54.0,  40.0,  62.0, 48.0,  13.0, 1],
    ["TP1",           64.0,  54.0,  80.0, 64.0,   8.5, 1],
    ["SB2",           74.0,  38.0,  82.0, 50.0,   8.5, 1],
    ["RS-485 cluster",42.0,  54.0,  62.0, 64.0,   2.0, 1],
    ["Driver strip",  86.0,  30.0, 103.0, 60.0,   3.0, 1],
    ["D1 D2",         94.6,  66.0, 103.4, 76.0,   3.0, 1],
    ["F1 F2 F3",     102.0,  12.0, 114.0, 26.0,   2.0, 1],
];

// ---------------------------------------------------------------- SHELL

// Outside size kept from the second test print (decided 3 Nov 2026).
OW = 136.5;                   // outside width (X)
OD = 99.0;                    // outside depth (Y)
WALL = 2.0;                   // 1.6 printed 4 Nov felt a bit fragile. 2.0 is
                              // the most this footprint takes: thicker pushes
                              // the left arms into the lid columns
FLOOR = 1.6;
LID_T = 2.0;                  // 1.6 -> 2.0 on 4 Nov, with the walls
CORNER_R = 2.5;               // outside corner radius

// Board to inner wall. Right: DC2's face to the wall. Cable side holds the
// 5 mm gland nuts plus 12 mm for cores and ferrules. Left and bottom take
// what is left of the fixed outside size (2.0 each with 2.0 walls).
GAP_R = 0.5;
GAP_T = 13.0;
GAP_L = OW - 2 * WALL - PCB_W - GAP_R;
GAP_B = OD - 2 * WALL - PCB_D - GAP_T;

// Board support
STANDOFF_H = 3.0;             // floor to board underside
STANDOFF_OD = 6.0;            // inside the 3 mm copper keep out
PEG_D = 2.6;                  // through the 3.0 mm board hole
PEG_PROUD = 0.8;              // peg tip above the board top
PEG_CHAMFER = 0.4;

// Air above the ESP32. 2 mm plus 1 mm so the M16 gland nuts clear the lid
CLEAR_ABOVE_TALLEST = 3.0;

// Lid
REBATE_W = 0.8;               // rebate width; depth is LID_T, lid flush
FIT_CLR = 0.15;               // lid edge to rebate wall

// Lid columns press the board down at each mounting hole
COLUMN_OD = 6.0;
COLUMN_OD_PER_HOLE = [6.0, 6.0, 6.0, 6.0];   // shrink where a part is close
COLUMN_PRELOAD = 0.2;         // column ends this far below the board top
SOCKET_D = 3.2;               // recess for the peg tip
SOCKET_DEPTH = 1.2;

// Snap arms, hanging from the lid underside
ARM_W = 5.0;
ARM_T = 1.2;
ARM_L = 8.0;
HOOK = 0.9;                   // how far the hook reaches into the window
HOOK_RAMP = 1.8;              // lead in height (bottom of the hook)
HOOK_TIP = 0.4;               // flat on the hook tip
ARM_CLR = 0.15;               // arm outer face to the inner wall
WIN_CLR = 0.3;                // window wider than the arm, each side
WIN_BELOW = 0.3;              // window extends below the hook
WIN_ABOVE = 0.1;              // play between hook catch and window top
FLEX_MARGIN = 0.3;            // extra free room inside a flexed arm (check)
// [wall, board coordinate along that wall]. Left arms sit level with the
// left holes (the 2.8 mm gap keeps them off the board and columns). The
// right gap is only 0.5, so the right pair sits on the bottom and cable
// walls next to the right holes.
ARMS = [["left", 4], ["left", 76], ["bottom", 126], ["top", 126]];

// Cable glands, top wall: [board X, hole, lid label, nut across flats EST]
// 12.3 = M12 x 1.5, 16.3 = M16 x 1.5
GLANDS = [
    [19.7,  16.3, "PROBE 1",   22.0],   // J2
    [43.0,  16.3, "PROBE 2",   22.0],   // J3
    [63.5,  12.3, "FLOW",      16.0],   // J4
    [82.0,  12.3, "FLOAT",     16.0],   // J5
    [111.0, 16.3, "VALVE+SOL", 22.0],   // J9, valve and backup solenoid.
                                        // M16 since 7 Nov, like the probes
];
GLAND_BOTTOM_ABOVE_FLOOR = 4.5;
GLAND_NUT_T = 5.0;            // measured
// Nut orientation per gland: 0 = flats top and bottom (needed for M16 to
// clear the lid), 30 = corners top and bottom (narrower sideways)
GLAND_NUT_ROT = [0, 0, 30, 30, 0];

// DC2: plain round hole, right angled PSU plug stays
JACK_BORE = 11.5;

// Vents: tilted slots, intake low on the bottom wall, exhaust high on the
// left and right walls. 1.2 mm keeps them blind in a 1.6 mm wall.
VENTS = true;
VENT_SLOT_H = 1.2;
VENT_SLOT_L = 14.0;
VENT_TILT = 55;
VENTS_BOTTOM_X = [20, 36, 70, 86, 102];
VENTS_BOTTOM_ROWS = [4, 10];          // above the board top
VENTS_LEFT_Y = [16, 30, 44, 58];      // 72 moved to 44, clear of an arm
VENTS_RIGHT_Y = [34, 64, 79];
VENTS_SIDE_ROWS_BELOW_LID = [9, 15];

// Labels engraved into the lid top
LABELS = true;
FONT = "Liberation Sans:style=Bold";
LABEL_H = 2.6;
LABEL_DEPTH = 0.5;
LABEL_EDGE = 3.5;             // outer cable edge to the top of the text
LABEL_JACK = "24V";
TITLE = "Berkey Water Filler";
TITLE_H = 7.0;

// Views
EXPLODE = 35;
PLATE_GAP = 8;                // base and lid side by side in Y on the plate

$fn = 48;

// ---------------------------------------------------------------- DERIVED

IW = OW - 2 * WALL;
ID = OD - 2 * WALL;
INNER_R = max(CORNER_R - WALL, 0.01);
PCB_Z = FLOOR + STANDOFF_H;           // board underside
PCB_TOP = PCB_Z + PCB_T;
LID_BOT = PCB_TOP + ESP32_H + CLEAR_ABOVE_TALLEST;
H = LID_BOT + LID_T;                  // outside height, lid on
JACK_Z = PCB_TOP + JACK_Z_ABOVE_PCB;
ARM_ZB = LID_BOT - ARM_L;             // bottom of an arm
HOOK_ZC = ARM_ZB + HOOK_RAMP + HOOK_TIP;  // catch face

function bx(x) = WALL + GAP_L + x;
function by(y) = WALL + GAP_B + y;
function gland_z(d) = FLOOR + GLAND_BOTTOM_ABOVE_FLOOR + d / 2;
function along(w, a) = (w == "left" || w == "right") ? by(a) : bx(a);

assert(GAP_L >= 0.5 && GAP_B >= 0.5, "outside size too small for the board");
assert(BOTTOM_PROTRUSION < STANDOFF_H, "leads reach the floor");
assert(LABEL_DEPTH < LID_T - 0.6, "labels too deep for the lid");

echo(str("Berkey enclosure: outside ", OW, " x ", OD, " x ", H,
         " mm, gaps L ", GAP_L, " R ", GAP_R, " B ", GAP_B, " T ", GAP_T));

// ---------------------------------------------------------------- HELPERS

module rrect(w, d, r) {
    if (r <= 0.01) square([w, d]);
    else translate([r, r]) offset(r = r) square([w - 2 * r, d - 2 * r]);
}

module rbox(x, y, z, w, d, h, r) {
    translate([x, y, z]) linear_extrude(h) rrect(w, d, r);
}

// Local wall frame: x = along the wall (centred on world coordinate a),
// y = n, outward from the wall's inner face, z = world height.
module on_wall(w, a) {
    if (w == "bottom")
        multmatrix([[1, 0, 0, a], [0, -1, 0, WALL], [0, 0, 1, 0]]) children();
    else if (w == "top")
        multmatrix([[1, 0, 0, a], [0, 1, 0, OD - WALL], [0, 0, 1, 0]]) children();
    else if (w == "left")
        multmatrix([[0, -1, 0, WALL], [1, 0, 0, a], [0, 0, 1, 0]]) children();
    else if (w == "right")
        multmatrix([[0, 1, 0, OW - WALL], [1, 0, 0, a], [0, 0, 1, 0]]) children();
}

// 2D profile in (n, z), extruded `len` along the wall, centred
module wall_profile(len, pts) {
    multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0]])
        linear_extrude(height = len, center = true) polygon(pts);
}

// ---------------------------------------------------------------- ARMS

module arm() {
    // body, from the arm bottom into the lid plate
    translate([-ARM_W / 2, -ARM_CLR - ARM_T, ARM_ZB])
        cube([ARM_W, ARM_T, ARM_L + 0.01]);
    // hook: lead in ramp at the bottom, flat catch on top
    wall_profile(ARM_W, [
        [-ARM_CLR - 0.01, ARM_ZB],
        [HOOK, ARM_ZB + HOOK_RAMP],
        [HOOK, HOOK_ZC],
        [-ARM_CLR - 0.01, HOOK_ZC]]);
}

module arm_window() {
    translate([-(ARM_W / 2 + WIN_CLR), -1, ARM_ZB - WIN_BELOW])
        cube([ARM_W + 2 * WIN_CLR, WALL + 2,
              HOOK_RAMP + HOOK_TIP + WIN_BELOW + WIN_ABOVE]);
}

// Room an arm needs on its inside when it flexes to pass the wall (check)
module arm_flex() {
    d = HOOK + FLEX_MARGIN;
    translate([-ARM_W / 2, -ARM_CLR - ARM_T - d, ARM_ZB])
        cube([ARM_W, d, ARM_L - 0.01]);
}

// ---------------------------------------------------------------- VENTS

function vent_rise() = (WALL / 2) * tan(VENT_TILT)
                     + (VENT_SLOT_H / 2) / cos(VENT_TILT);

module vent_slot(w, a, zc) {
    L = VENT_SLOT_L; h = VENT_SLOT_H; d = WALL * 3 + 4;
    if (w == "bottom")
        intersection() {
            translate([a, WALL / 2, zc]) rotate([VENT_TILT, 0, 0])
                cube([L, d, h], center = true);
            translate([a - L, -1, 0]) cube([2 * L, WALL + 1.01, H]);
        }
    else if (w == "left")
        intersection() {
            translate([WALL / 2, a, zc]) rotate([0, -VENT_TILT, 0])
                cube([d, L, h], center = true);
            translate([-1, a - L, 0]) cube([WALL + 1.01, 2 * L, H]);
        }
    else if (w == "right")
        intersection() {
            translate([OW - WALL / 2, a, zc]) rotate([0, VENT_TILT, 0])
                cube([d, L, h], center = true);
            translate([OW - WALL - 0.01, a - L, 0]) cube([WALL + 1.01, 2 * L, H]);
        }
}

module vents() {
    if (VENTS) {
        for (x = VENTS_BOTTOM_X, r = VENTS_BOTTOM_ROWS)
            vent_slot("bottom", bx(x), PCB_TOP + r);
        for (r = VENTS_SIDE_ROWS_BELOW_LID) {
            for (y = VENTS_LEFT_Y) vent_slot("left", by(y), LID_BOT - r);
            for (y = VENTS_RIGHT_Y) vent_slot("right", by(y), LID_BOT - r);
        }
    }
}

// ---------------------------------------------------------------- BASE

module standoff_peg(p) {
    translate([bx(p[0]), by(p[1]), FLOOR - 0.01]) {
        cylinder(d = STANDOFF_OD, h = STANDOFF_H + 0.01);
        cylinder(d = PEG_D, h = STANDOFF_H + PCB_T + PEG_PROUD - PEG_CHAMFER);
        translate([0, 0, STANDOFF_H + PCB_T + PEG_PROUD - PEG_CHAMFER])
            cylinder(d1 = PEG_D, d2 = PEG_D - 2 * PEG_CHAMFER, h = PEG_CHAMFER + 0.01);
    }
}

module base() {
    difference() {
        union() {
            difference() {
                rbox(0, 0, 0, OW, OD, H, CORNER_R);
                rbox(WALL, WALL, FLOOR, IW, ID, H, INNER_R);
                rbox(WALL - REBATE_W, WALL - REBATE_W, LID_BOT,
                     IW + 2 * REBATE_W, ID + 2 * REBATE_W, H, INNER_R + REBATE_W);
            }
            for (p = PCB_HOLES) standoff_peg(p);
        }
        // gland holes
        for (g = GLANDS)
            translate([bx(g[0]), OD - WALL - 1, gland_z(g[1])])
                rotate([-90, 0, 0]) cylinder(d = g[1], h = WALL + 2, $fn = 96);
        // DC2 hole
        translate([OW - WALL - 1, by(JACK_Y), JACK_Z])
            rotate([0, 90, 0]) cylinder(d = JACK_BORE, h = WALL + 2, $fn = 96);
        vents();
        for (a = ARMS) on_wall(a[0], along(a[0], a[1])) arm_window();
    }
}

// ---------------------------------------------------------------- LID

module columns(margin = 0) {
    for (i = [0 : len(PCB_HOLES) - 1]) {
        p = PCB_HOLES[i];
        translate([bx(p[0]), by(p[1]), PCB_TOP - COLUMN_PRELOAD])
            cylinder(d = COLUMN_OD_PER_HOLE[i] + 2 * margin,
                     h = LID_BOT - PCB_TOP + COLUMN_PRELOAD + 0.01);
    }
}

module label(t, size) {
    linear_extrude(LABEL_DEPTH + 0.5)
        text(t, size = size, font = FONT, halign = "center", valign = "bottom");
}

module lid_labels() {
    z0 = H - LABEL_DEPTH;
    for (g = GLANDS)
        translate([bx(g[0]), OD - LABEL_EDGE - LABEL_H, z0]) label(g[2], LABEL_H);
    translate([OW - LABEL_EDGE - 4, by(JACK_Y) - LABEL_H / 2, z0])
        label(LABEL_JACK, LABEL_H);
    translate([OW / 2, OD / 2 - TITLE_H / 2, z0]) label(TITLE, TITLE_H);
}

module lid() {
    e = REBATE_W - FIT_CLR;
    difference() {
        union() {
            rbox(WALL - e, WALL - e, LID_BOT, IW + 2 * e, ID + 2 * e, LID_T,
                 INNER_R + e);
            for (a = ARMS) on_wall(a[0], along(a[0], a[1])) arm();
            columns();
        }
        for (p = PCB_HOLES)
            translate([bx(p[0]), by(p[1]), PCB_TOP - COLUMN_PRELOAD - 0.01])
                cylinder(d = SOCKET_D, h = SOCKET_DEPTH + COLUMN_PRELOAD);
        if (LABELS) lid_labels();
    }
}

// ---------------------------------------------------------------- BOARD MODEL

module pcb() {
    difference() {
        translate([bx(0), by(0), PCB_Z]) cube([PCB_W, PCB_D, PCB_T]);
        for (p = PCB_HOLES)
            translate([bx(p[0]), by(p[1]), PCB_Z - 1])
                cylinder(d = PCB_HOLE_D, h = PCB_T + 2);
    }
}

module board_item(i) {
    b = BOARD_PARTS[i];
    translate([bx(b[1]), by(b[2]), PCB_TOP])
        cube([b[3] - b[1], b[4] - b[2], b[5]]);
}

module under_board() {
    difference() {
        translate([bx(0), by(0), PCB_Z - BOTTOM_PROTRUSION])
            cube([PCB_W, PCB_D, BOTTOM_PROTRUSION]);
        for (p = PCB_HOLES)
            translate([bx(p[0]), by(p[1]), 0])
                cylinder(d = STANDOFF_OD + 0.4, h = PCB_Z + 1);
    }
}

module board() {
    color("darkgreen") pcb();
    color("dimgray", 0.6) under_board();
    for (i = [0 : len(BOARD_PARTS) - 1])
        color(BOARD_PARTS[i][6] ? "orange" : "seagreen") board_item(i);
}

module gland_nut(i) {
    g = GLANDS[i];
    // flats top and bottom (circle with 6 sides has a corner at 0 deg)
    translate([bx(g[0]), OD - WALL - GLAND_NUT_T, gland_z(g[1])])
        rotate([-90, 0, 0]) rotate([0, 0, GLAND_NUT_ROT[i]])
            cylinder(r = g[3] / sqrt(3), h = GLAND_NUT_T, $fn = 6);
}

// ---------------------------------------------------------------- VIEWS

if (PART == "base") base();
else if (PART == "lid") lid();
else if (PART == "board") board();
else if (PART == "assembly") {
    color("gainsboro") base();
    color("lightsteelblue", 0.55) lid();
    board();
}
else if (PART == "exploded") {
    color("gainsboro") base();
    translate([0, 0, EXPLODE]) color("lightsteelblue") lid();
    board();
}
else if (PART == "plate") {
    // base upright; lid flipped, top face on the bed, arms and columns up
    base();
    translate([0, 2 * OD + PLATE_GAP, H]) rotate([180, 0, 0]) lid();
}
else if (PART == "lid_print")
    translate([0, OD, H]) rotate([180, 0, 0]) lid();
// check parts
else if (PART == "chk_item") board_item(ITEM);
else if (PART == "chk_pcb") union() { pcb(); under_board(); }
else if (PART == "chk_flex")
    for (a = ARMS) on_wall(a[0], along(a[0], a[1])) arm_flex();
else if (PART == "chk_nut") gland_nut(ITEM);
else if (PART == "chk_columns") columns(0.5);
