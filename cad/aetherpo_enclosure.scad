// ============================================================================
// AetherPO — TE / OP-XY / Braun Inspired Black Stealth Enclosure (v0.6)
// ============================================================================
// Design Language & v0.6 Upgrades:
//   - Compact flat 84.4 x 154.0 x 15.6 mm scientific calculator silhouette
//     (same length as v0.2, 1.2mm thinner; top forehead cut down to 7.7mm!)
//   - Simple L-notched PCB (80.0 x 148.6 mm, top-left corner notched for 802050
//     LiPo — NO thin top bridge, fully 2-layer PCB friendly! Retain the waste
//     block with 3x mouse-bite breakaway tabs during JLC SMT, then snap off)
//   - 802050 LiPo (8x20x50mm, ~850mAh) sits high in the top-left corner behind
//     the upper screen area (1.14mm Z gap below 2.25" LCD back for 0.5mm
//     insulating sheet), completely clear of 4x4 MX switch pins
//   - PO-33 inspired 3-edge port layout (ALL 3 mounted on PCB bottom, 100%
//     inside bottom_shell — top_shell has ZERO side port cutouts!):
//     * Left edge:      Line In / PO-33 Sync (3.5mm TRS, Y = +40.3)
//     * Right edge:     Line Out (3.5mm TRS, Y = +40.3, symmetric with Line In)
//     * Top-right edge: USB-C 16P (X = +27.5, on wide 19.8mm solid right arm)
//   - Enlarged 5+5 calculator-style tactile keys below screen (10.0 x 5.2 mm cap;
//     4+4 screen-aligned softkeys + ON power soft-latch + SHIFT)
//   - Centered countersunk 4015 mic pinhole at exact crosshair between [F4/S4] & [ON/SHIFT]
//   - 100% 3D-printable (MJF PA12 / SLA / FDM PLA-CF), ZERO supports!
// ============================================================================

part = "assembly"; // Options: "top", "bottom", "assembly", "plate_2d"

$fn = 48;

// --- Global Architectural Envelope ---
case_w       = 84.4;   // Scientific calculator width (X = -42.2 .. +42.2)
case_l       = 154.0;  // Compact calculator length (Y = -77.0 .. +77.0, same as v0.2!)
corner_r     = 2.2;    // Tight TE / OP-XY architectural corner radius
wall         = 2.0;    // Crisp 2.0mm precision wall

// --- Z-Axis Stack-up (Z = 0 at outer bottom) ---
bottom_floor = 1.6;
pcb_bottom_z = 8.0;    // 6.4mm clearance under PCB (fits 5.0mm bottom PJ-313 + 3.16mm USB-C + 3.10mm ESP32)
pcb_t        = 1.6;
pcb_top_z    = pcb_bottom_z + pcb_t; // 9.6 mm
plate_gap    = 3.5;    // Standard MX plate clearance
plate_t      = 1.5;    // 1.5mm integrated MX switch plate
deck_z       = pcb_top_z + plate_gap + plate_t; // 14.6 mm key-well deck surface
bezel_rim_h  = 1.0;    // Raised architectural framing bezel around top perimeter
top_z        = deck_z + bezel_rim_h; // 15.6 mm outer bezel top (1.2mm thinner than v0.2)
split_z      = 8.8;    // Clean split line inside PCB thickness (ALL 3 ports sit cleanly below split_z!)

// --- L-Notched Main PCB (80.0 x 148.6 mm, simple top-left corner notch for 802050) ---
pcb_w        = 80.0;   // X = -40.0 .. +40.0
pcb_l        = 148.6;  // Y = -74.3 .. +74.3
pcb_cut_xmax =  20.2;  // Top-left notch: X = [-40.0, +20.2], Y = [+51.4, +74.3]
pcb_cut_ymin =  51.4;  // Leaves wide 19.8 x 22.9 mm solid top-right arm for USB-C & speaker

// --- Key Grid (4 cols x 4 rows, MX 19.05mm pitch) ---
pitch  = 19.05;
col_xs = [-1.5 * pitch, -0.5 * pitch, 0.5 * pitch, 1.5 * pitch];
row_ys = [-1.25, -20.30, -39.35, -58.40];
mx_cutout = 14.0;

// --- 4x EC11 Encoders (Aligned with 4 Key Columns, non-clickable) ---
enc_y       = 18.6;
enc_hole_d  = 7.6;

// --- Upper Visor Band (2.25" TFT + 5x7 Speaker + 5+5 Enlarged Keys Below Screen + Mic) ---
header_y    = 59.0;    // Screen & speaker vertical center
visor_y     = 50.3;    // Visor spans Y = [31.3, 69.3] -> ultra-compact 7.7mm top forehead!
visor_w     = 77.2;
visor_h     = 38.0;

// 2.25" ST7789P3 bare panel: Glass 62.5 x 17.9 x 2.36 mm, Active Area 55.29 x 14.80 mm
// Narrow bezel (1.61mm) on Left (-X), COG/FPC chin (5.60mm) on Right (+X) -> AA center is 2.0mm left of glass center
scr_glass_x = -7.8;    // Glass spans X = [-39.05, +23.45], Y = [50.05, 67.95]
scr_glass_w = 62.5;
scr_glass_h = 17.9;
scr_aa_x    = -9.8;    // Active Area center (-7.8 - 2.0), aligns left edge with 4x4 keycaps
scr_aa_w    = 55.8;    // Viewing window (matches 55.69mm VA / 55.29mm AA)
scr_aa_h    = 15.2;    // Viewing window (matches 15.20mm VA / 14.80mm AA)

// 10x Enlarged Tactile Keys (5+5 layout, BOTH rows below screen)
// Left 4 columns align dead-center with the 4 equal columns of the 55.8mm screen AA (13.95mm pitch)
// Right 1 column (centered under speaker at X = +32.2): Row 1 = ON (power), Row 2 = SHIFT
sbtn_scr_pitch = scr_aa_w / 4; // 13.95mm -> X = [-30.725, -16.775, -2.825, +11.125]
sbtn_scr_xs    = [for (i = [-1.5 : 1 : 1.5]) scr_aa_x + i * sbtn_scr_pitch];
sbtn_pwr_x     = 32.2;         // Aligned with vertical 1511 speaker center
sbtn_r1_y      = 44.8;         // Upper row: F1, F2, F3, F4, ON (clears screen pocket Ymin=49.05)
sbtn_r2_y      = 35.8;         // Lower row: S1, S2, S3, S4, SHIFT (clears mid M2 boss Ymax=31.8)
sbtn_pts       = concat(
    [for (x = sbtn_scr_xs) [x, sbtn_r1_y]],
    [[sbtn_pwr_x, sbtn_r1_y]], // Index 4: ON (calculator power soft-latch)
    [for (x = sbtn_scr_xs) [x, sbtn_r2_y]],
    [[sbtn_pwr_x, sbtn_r2_y]]  // Index 9: SHIFT
);
sbtn_cut_w  = 10.6;    // Enlarged calculator-style keycap (10.0 x 5.2 mm exposed cap)
sbtn_cut_h  = 5.8;
sbtn_cut_r  = 1.2;

// 1511 Speaker rotated 90 deg vertically (11.4 x 15.4 mm, 5x7 circular dot-matrix grille)
spk_x       = 32.2;
spk_y       = header_y;
spk_w       = 11.4;
spk_h       = 15.4;

// 4015 Mic placed at exact geometric crosshair between [F4/S4] and [ON/SHIFT]
mic_x       = 21.65;
mic_y       = 40.3;
mic_hole_d  = 1.8;
mic_dish_d  = 3.4;     // Subtle 0.35mm shallow countersunk acoustic dish (TE / OP-1 style)

// --- 802050 LiPo Battery Bay (top-left corner L-notch, behind upper screen) ---
// 802050 nominal: 8.0 x 20.0 x 50.0 mm (max ~52mm w/ protection board)
bat_x       = -7.5;    // Bay inner X = [-33.6, +18.6] (clears top-left M2 standoff Xmax=-34.4)
bat_y       = 63.75;   // Bay inner Y = [+53.0, +74.5] (1.14mm Z gap below 2.25" LCD back)
bat_w       = 52.2;
bat_l       = 21.5;
bat_wall    = 1.4;

// --- PO-33 Inspired 3-Edge I/O Ports (ALL 3 on PCB Bottom -> 100% inside bottom_shell!) ---
port_audio_y = 40.3;   // Left = Line In/Sync (-X), Right = Line Out (+X), midway between R1 & R2 keys
port_usb_x   = 27.5;   // Top-right edge (+Y), centered on wide 19.8mm solid PCB arm (clears screw & battery)

// --- 6x M2 Mounting Screws ---
// Index 0 (top-left [-37.0, 72.0]) sits beside the battery in the PCB notch and clamps
// the tall bottom-shell standoff (Z=1.6..9.6) directly against the top-shell boss.
screw_pts = [
    [-37.0,  72.0],
    [ 37.0,  72.0],
    [-37.0,  29.4],
    [ 37.0,  29.4],
    [-37.0, -71.5],
    [ 37.0, -71.5]
];

// ============================================================================
// Helper Primitives
// ============================================================================

module rrect_2d(w, l, r) {
    offset(r = r)
        square([w - 2 * r, l - 2 * r], center = true);
}

// Simple L-notched PCB 2D outline (top-left corner cut out for 802050 battery)
module pcb_outline_2d() {
    difference() {
        rrect_2d(pcb_w, pcb_l, 2.0);
        translate([(-pcb_w / 2 - 2 + pcb_cut_xmax) / 2, (pcb_cut_ymin + pcb_l / 2 + 2) / 2])
            square([pcb_cut_xmax - (-pcb_w / 2 - 2), (pcb_l / 2 + 2) - pcb_cut_ymin], center = true);
    }
}

// Architectural body with crisp micro-chamfers (TE / Braun aesthetic)
module arch_box(w, l, h, r, ch_bot = 0, ch_top = 0) {
    hull() {
        if (ch_bot > 0) {
            linear_extrude(height = 0.01)
                rrect_2d(w - 2 * ch_bot, l - 2 * ch_bot, max(0.4, r - ch_bot * 0.4));
            translate([0, 0, ch_bot])
                linear_extrude(height = 0.01)
                    rrect_2d(w, l, r);
        } else {
            linear_extrude(height = 0.01)
                rrect_2d(w, l, r);
        }
        if (ch_top > 0) {
            translate([0, 0, h - ch_top])
                linear_extrude(height = 0.01)
                    rrect_2d(w, l, r);
            translate([0, 0, h - 0.01])
                linear_extrude(height = 0.01)
                    rrect_2d(w - 2 * ch_top, l - 2 * ch_top, max(0.4, r - ch_top * 0.4));
        } else {
            translate([0, 0, h - 0.01])
                linear_extrude(height = 0.01)
                    rrect_2d(w, l, r);
        }
    }
}

module pill_cutout_y(w, h, depth) {
    rotate([90, 0, 0])
        linear_extrude(height = depth, center = true)
            hull() {
                translate([-(w - h) / 2, 0]) circle(d = h);
                translate([ (w - h) / 2, 0]) circle(d = h);
            }
}

module bottom_port_cutouts() {
    // 1. Top-right USB-C receptacle (Bottom SMT, Z = 4.3..8.5, cleanly below split_z=8.8)
    translate([port_usb_x, case_l / 2, pcb_bottom_z - 1.6])
        pill_cutout_y(9.8, 4.2, wall * 3.5);
    // 2. Left-edge Line In / PO-33 Sync 3.5mm TRS (Bottom-mounted, Z = 2.4..8.6, below split_z=8.8)
    translate([-case_w / 2, port_audio_y, pcb_bottom_z - 2.5])
        rotate([0, 90, 0]) cylinder(d = 6.2, h = wall * 3.5, center = true);
    // 3. Right-edge Line Out 3.5mm TRS (Bottom-mounted, Z = 2.4..8.6, below split_z=8.8)
    translate([ case_w / 2, port_audio_y, pcb_bottom_z - 2.5])
        rotate([0, 90, 0]) cylinder(d = 6.2, h = wall * 3.5, center = true);
}

// ============================================================================
// PART 1: 3D-Printed Top Shell (Flat, Zero Side Cutouts, 100% Support-Free!)
// Print orientation: Upside-down on flat bezel top face
// ============================================================================

module top_shell() {
    top_h = top_z - split_z;
    plate_bot_z = deck_z - plate_t; // 13.1 mm
    difference() {
        union() {
            // Outer architectural shell with crisp 0.45mm micro-chamfer on top perimeter
            difference() {
                translate([0, 0, split_z])
                    arch_box(case_w, case_l, top_h, corner_r, ch_bot = 0, ch_top = 0.45);

                // Hollow interior cavity (leaves exact 1.5mm MX plate under deck_z)
                translate([0, 0, split_z - 0.1])
                    linear_extrude(height = plate_bot_z - split_z + 0.1)
                        rrect_2d(case_w - 2 * wall, case_l - 2 * wall, max(0.8, corner_r - wall * 0.6));

                // Interlocking alignment lip (female groove along split edge)
                translate([0, 0, split_z - 0.05])
                    linear_extrude(height = 1.0)
                        rrect_2d(case_w - wall, case_l - wall, max(1.0, corner_r - wall * 0.3));
            }

            // Internal structural features (overlapped 0.4mm into plate underside)
            // 1. 6x M2 Brass Heat-Set Insert Bosses
            for (pt = screw_pts) {
                translate([pt[0], pt[1], pcb_top_z + 0.1])
                    cylinder(d = 4.8, h = plate_bot_z - pcb_top_z + 0.4);
            }

            // 2. 1511 Speaker Acoustic Sealing Rim (rotated 90 deg vertically)
            translate([spk_x, spk_y, plate_bot_z - 1.2])
                linear_extrude(height = 1.6)
                    difference() {
                        rrect_2d(spk_w + 2.2, spk_h + 2.2, 1.0);
                        rrect_2d(spk_w, spk_h, 0.5);
                    }

            // 3. 4015 Silicone-Boot Mic Retention Collar (centered between F4/S4 and ON/SHIFT)
            translate([mic_x, mic_y, plate_bot_z - 2.6])
                cylinder(d = 7.0, h = 3.0);

            // 4. 2.25" Screen Glass Alignment Pocket (left rim merges into inner wall; right short-edge FPC notch)
            translate([scr_glass_x, header_y, plate_bot_z - 2.4])
                linear_extrude(height = 2.8)
                    difference() {
                        translate([-0.3, 0]) rrect_2d(scr_glass_w + 2.6, scr_glass_h + 2.0, 1.0);
                        rrect_2d(scr_glass_w, scr_glass_h, 0.4);
                        translate([scr_glass_w / 2 + 0.5, 0]) square([3.0, 12.0], center = true);
                    }
        }

        // --- Architectural Stepped Front Face Details (TE / OP-XY Style) ---
        // A. Recessed Keypad Deck (1.0mm sunken tray framing the 4x4 glossy black keys)
        translate([0, -29.825, deck_z])
            linear_extrude(height = bezel_rim_h + 0.5)
                rrect_2d(77.2, 77.4, 1.4);

        // B. Recessed Encoder Bar Channel (1.0mm sunken horizontal track for the 4 knobs)
        translate([0, enc_y, deck_z])
            linear_extrude(height = bezel_rim_h + 0.5)
                rrect_2d(77.2, 16.4, 1.4);

        // C. Recessed Full-Width Visor Band (unifies 2.25" screen + 5x7 dot grille + 5+5 big keys + mic)
        translate([0, visor_y, deck_z])
            linear_extrude(height = bezel_rim_h + 0.5)
                rrect_2d(visor_w, visor_h, 1.4);

        // D. Subtle Recessed Shadow Seam along the bottom edge of top_shell (0.35mm deep)
        translate([0, 0, split_z - 0.05])
            linear_extrude(height = 0.40)
                difference() {
                    rrect_2d(case_w + 1.0, case_l + 1.0, corner_r + 0.5);
                    rrect_2d(case_w - 0.7, case_l - 0.7, max(0.8, corner_r - 0.35));
                }

        // --- Functional Precision Cutouts ---
        // 4x4 MX Switch Cutouts (14.0 x 14.0 mm)
        for (x = col_xs) {
            for (y = row_ys) {
                translate([x, y, deck_z - plate_t / 2])
                    cube([mx_cutout, mx_cutout, plate_t + 2.0], center = true);
            }
        }

        // 10x Enlarged Tactile Button Cutouts (5+5 below screen)
        for (pt = sbtn_pts) {
            translate([pt[0], pt[1], deck_z - plate_t / 2])
                linear_extrude(height = plate_t + 2.0, center = true)
                    rrect_2d(sbtn_cut_w, sbtn_cut_h, sbtn_cut_r);
        }

        // 4x EC11 Encoder Holes + crisp 0.3mm index tick marks at 12-o'clock
        for (x = col_xs) {
            translate([x, enc_y, deck_z - plate_t / 2])
                cylinder(d = enc_hole_d, h = plate_t + 2.0, center = true);
            translate([x, enc_y + 7.2, deck_z - 0.2])
                cube([0.7, 1.4, 0.5], center = true);
        }

        // 2.25" ST7789P3 Screen Viewing Window (centered on Active Area)
        translate([scr_aa_x, header_y, deck_z - plate_t / 2])
            linear_extrude(height = plate_t + 2.0, center = true)
                rrect_2d(scr_aa_w, scr_aa_h, 0.6);

        // Dieter Rams / TE Precision 5x7 Vertical Circular Dot-Matrix Speaker Grille (Ø1.2mm holes)
        for (ix = [-2:2]) {
            for (iy = [-3:3]) {
                translate([spk_x + ix * 2.1, spk_y + iy * 2.1, deck_z - plate_t / 2])
                    cylinder(d = 1.2, h = plate_t + 2.0, center = true, $fn = 20);
            }
        }

        // 4015 Mic Pocket + Acoustic Pinhole + Shallow Countersunk Dish
        translate([mic_x, mic_y, plate_bot_z - 2.8])
            cylinder(d = 5.0, h = 2.8);
        translate([mic_x, mic_y, deck_z - plate_t / 2])
            cylinder(d = mic_hole_d, h = plate_t + 2.0, center = true);
        translate([mic_x, mic_y, deck_z - 0.35])
            cylinder(d1 = mic_hole_d, d2 = mic_dish_d, h = 0.45);

        // 6x M2 Brass Heat-Set Insert Bores
        for (pt = screw_pts) {
            translate([pt[0], pt[1], pcb_top_z])
                cylinder(d = 3.2, h = 3.3);
        }
    }
}

// ============================================================================
// PART 2: 3D-Printed Bottom Shell (All 3 Ports + Grip + Top-Left Battery Bay)
// Print orientation: Flat on outer bottom face (support-free!)
// ============================================================================

module bottom_shell() {
    difference() {
        union() {
            // Architectural bottom chassis with 1.6mm angled lower edge taper
            arch_box(case_w, case_l, split_z, corner_r, ch_bot = 1.6, ch_top = 0);

            // Male interlocking lip along split line
            translate([0, 0, split_z - 0.35])
                linear_extrude(height = 1.2)
                    difference() {
                        rrect_2d(case_w - wall - 0.3, case_l - wall - 0.3, max(0.8, corner_r - wall * 0.35));
                        rrect_2d(case_w - 2 * wall, case_l - 2 * wall, max(0.6, corner_r - wall * 0.6));
                    }
        }

        // Hollow interior cavity
        translate([0, 0, bottom_floor])
            linear_extrude(height = split_z - bottom_floor + 1.5)
                rrect_2d(case_w - 2 * wall, case_l - 2 * wall, max(0.6, corner_r - wall * 0.6));

        // All 3 Port Cutouts (Left Line In, Right Line Out, Top-Right USB-C)
        bottom_port_cutouts();

        // Subtle Tactile Grip Serrations on Lower Left & Right Sidewalls (calculator grip feel)
        for (side = [-1, 1]) {
            for (gy = [-55 : 2.8 : -15]) {
                translate([side * (case_w / 2 - 0.15), gy, 5.2])
                    cube([0.8, 0.9, 4.6], center = true);
            }
        }

        // Geometric TE-style Recessed Rear Panel Accent Grooves (0.35mm deep)
        translate([0, -29.8, -0.05])
            linear_extrude(height = 0.4)
                difference() {
                    rrect_2d(46.0, 62.0, 2.0);
                    rrect_2d(44.8, 60.8, 1.4);
                }

        // Bottom recessed pinhole access for BOOT & RST recovery buttons
        translate([10.0, 30.0, -0.1]) cylinder(d = 2.0, h = bottom_floor + 0.5);
        translate([16.0, 30.0, -0.1]) cylinder(d = 2.0, h = bottom_floor + 0.5);

        // 6x M2 Countersunk Screw Holes
        for (pt = screw_pts) {
            translate([pt[0], pt[1], -0.1])
                cylinder(d = 4.4, h = 1.8);
            translate([pt[0], pt[1], -0.1])
                cylinder(d = 2.3, h = pcb_top_z + 1.0);
        }
    }

    // Internal PCB Standoffs (index 0 top-left rises to pcb_top_z=9.6 inside PCB notch)
    for (i = [0 : len(screw_pts) - 1]) {
        pt = screw_pts[i];
        st_top = (i == 0) ? pcb_top_z : pcb_bottom_z;
        translate([pt[0], pt[1], bottom_floor - 0.4])
            difference() {
                cylinder(d = 5.2, h = st_top - bottom_floor + 0.4);
                translate([0, 0, -0.1])
                    cylinder(d = 2.3, h = st_top - bottom_floor + 0.6);
            }
    }

    // 802050 LiPo Battery Cradle (top-left corner, inner 52.2 x 21.5 mm at (-7.5, +63.75))
    translate([bat_x, bat_y, bottom_floor - 0.4])
        linear_extrude(height = 6.6)
            difference() {
                rrect_2d(bat_w + 2 * bat_wall, bat_l + 2 * bat_wall, 1.4);
                rrect_2d(bat_w, bat_l, 0.8);
                // Clip top outer rim cleanly so it merges with inner top sidewall
                translate([0, bat_l / 2 + bat_wall + 0.4])
                    square([bat_w + 4.0, 2.0], center = true);
                // Battery lead wire pass-through notch on bottom-right edge (toward TP4056)
                translate([15.5, -bat_l / 2 - bat_wall / 2])
                    square([10.0, bat_wall + 1.5], center = true);
            }

    // Anti-Flex Support Ribs under 4x4 MX grid (placed cleanly between switch columns)
    for (sx = [-19.05, 0.0, 19.05]) {
        translate([sx - 0.7, -61.0, bottom_floor - 0.4])
            cube([1.4, 62.0, 4.4], center = false);
    }
}

// ============================================================================
// 2D Plate Projection (DXF Export for EasyEDA / KiCad Coordinate Alignment)
// ============================================================================

module top_plate_2d() {
    difference() {
        pcb_outline_2d();
        for (x = col_xs) for (y = row_ys)
            translate([x, y]) square([mx_cutout, mx_cutout], center = true);
        for (pt = sbtn_pts)
            translate([pt[0], pt[1]]) rrect_2d(sbtn_cut_w, sbtn_cut_h, sbtn_cut_r);
        for (x = col_xs)
            translate([x, enc_y]) circle(d = enc_hole_d);
        translate([scr_aa_x, header_y]) rrect_2d(scr_aa_w, scr_aa_h, 0.6);
        for (ix = [-2:2]) for (iy = [-3:3])
            translate([spk_x + ix * 2.1, spk_y + iy * 2.1]) circle(d = 1.2, $fn = 20);
        translate([mic_x, mic_y]) circle(d = mic_hole_d);
        for (i = [1 : len(screw_pts) - 1])
            translate([screw_pts[i][0], screw_pts[i][1]]) circle(d = 2.2);
    }
}

// ============================================================================
// Visualization Mockup (Black Stealth + Glossy Black Keycaps + TE Accents)
// ============================================================================

module mockup_internals() {
    // Matte Black L-Notched PCB
    color([0.08, 0.08, 0.09])
        translate([0, 0, pcb_bottom_z])
            linear_extrude(height = pcb_t)
                pcb_outline_2d();

    // 802050 Silver LiPo Pouch Battery in top-left corner notch (50 x 20 x 8 mm)
    color([0.78, 0.80, 0.84])
        translate([bat_x, bat_y, bottom_floor + 0.1])
            linear_extrude(height = 8.0)
                rrect_2d(50.0, 20.0, 1.5);

    // 4x Stealth Fluted Knobs (Dark Charcoal, Gunmetal, Slate + 1 TE Burnt Orange)
    kn_colors = [[0.14,0.14,0.16], [0.22,0.22,0.25], [0.34,0.34,0.38], [0.92,0.32,0.08]];
    for (i = [0:3]) {
        color(kn_colors[i])
            translate([col_xs[i], enc_y, deck_z + 0.6])
                cylinder(d = 12.6, h = 7.2);
    }

    // 10x Enlarged Tactile Keycaps (5+5 below screen; index 4 = ON burnt orange, 9 = SHIFT warm slate)
    for (i = [0 : len(sbtn_pts) - 1]) {
        pt = sbtn_pts[i];
        c = (i == 4) ? [0.92, 0.32, 0.08] : (i == 9) ? [0.38, 0.38, 0.42] : [0.16, 0.16, 0.18];
        color(c)
            translate([pt[0], pt[1], deck_z - 1.2])
                linear_extrude(height = 2.6)
                    rrect_2d(sbtn_cut_w - 0.6, sbtn_cut_h - 0.6, 1.0);
    }

    // 16x Glossy Black Low-Profile Keycaps (17.6 x 17.6 x 5.0 mm)
    for (x = col_xs) {
        for (y = row_ys) {
            color([0.05, 0.05, 0.06])
                translate([x, y, deck_z + 3.0])
                    cube([17.6, 17.6, 5.0], center = true);
        }
    }
}

// ============================================================================
// Entry Point
// ============================================================================

if (part == "top") {
    rotate([180, 0, 0]) translate([0, 0, -top_z]) top_shell();
} else if (part == "bottom") {
    bottom_shell();
} else if (part == "plate_2d") {
    top_plate_2d();
} else {
    color([0.11, 0.11, 0.12]) bottom_shell();
    color([0.14, 0.14, 0.16]) top_shell();
    mockup_internals();
}
