// ============================================================================
// AetherPO — TE / OP-XY / Braun Inspired Black Stealth Enclosure (v0.2)
// ============================================================================
// Design Language:
//   - Crisp architectural geometry (tight R=2.2mm corners, flat planar decks)
//   - Visual slimming via stepped lower chassis bevel + recessed perimeter shadow seam
//   - Full-width recessed upper visor band unifying 4 top keys + 2.25" TFT + 6 bottom keys (4+2) + 5x7 vertical speaker grille + mic
//   - Dieter Rams / TE precision 5x7 vertical circular dot-matrix 1511 speaker grille
//   - Recessed architectural key-well frame for 4x4 glossy black low-profile keycaps
//   - Subtle side tactile grip serrations + integrated bottom-left lanyard slot
//   - 100% 3D-printable (MJF PA12 black nylon / PLA-CF matte black), zero supports
// ============================================================================

part = "assembly"; // Options: "top", "bottom", "assembly", "plate_2d"

$fn = 48;

// --- Global Architectural Envelope ---
case_w       = 84.4;   // Sleeker scientific calculator width
case_l       = 154.0;
corner_r     = 2.2;    // Tight TE / OP-XY architectural corner radius
wall         = 2.0;    // Crisp 2.0mm precision wall

// --- Z-Axis Stack-up (Z = 0 at outer bottom) ---
bottom_floor = 1.6;
pcb_bottom_z = 9.4;    // 7.8mm clearance under PCB (503450 LiPo + EVA + trimmed pins)
pcb_t        = 1.6;
pcb_top_z    = pcb_bottom_z + pcb_t; // 11.0 mm
plate_gap    = 3.5;    // Standard MX plate clearance
plate_t      = 1.5;    // 1.5mm integrated MX switch plate
deck_z       = pcb_top_z + plate_gap + plate_t; // 16.0 mm key-well deck surface
bezel_rim_h  = 0.8;    // Subtle raised architectural framing bezel around top perimeter
top_z        = deck_z + bezel_rim_h; // 16.8 mm outer bezel top
split_z      = 9.8;    // Clean split line with recessed shadow groove (below 3.5mm jacks)

// --- Main PCB ---
pcb_w = 80.0;
pcb_l = 148.6;

// --- Key Grid (4 cols x 4 rows, MX 19.05mm pitch) ---
pitch  = 19.05;
col_xs = [-1.5 * pitch, -0.5 * pitch, 0.5 * pitch, 1.5 * pitch];
row_ys = [-1.25, -20.30, -39.35, -58.40];
mx_cutout = 14.0;

// --- 4x EC11 Encoders (Aligned with 4 Key Columns, non-clickable) ---
enc_y       = 18.6;
enc_hole_d  = 7.6;
enc_well_d  = 14.4;    // Subtle 0.4mm countersunk architectural ring around each knob

// --- Top Visor Header (4 top keys + 2.25" 76x284 Screen + 6 bottom keys [4+2] + 5x7 Vertical Dot Speaker Grille + Mic) ---
header_y    = 49.0;    // Centered cleanly inside visor band
visor_y     = 49.0;
visor_w     = 77.2;
visor_h     = 35.4;

// 2.25" ST7789P3 bare panel: Glass 62.5 x 17.9 x 2.36 mm, Active Area 55.29 x 14.80 mm
// Narrow bezel (1.61mm) on Left (-X), COG/FPC chin (5.60mm) on Right (+X) -> AA center is 2.0mm left of glass center
scr_glass_x = -7.8;    // Glass spans X = [-39.05, +23.45], left pocket rim merges into inner wall
scr_glass_w = 62.5;
scr_glass_h = 17.9;
scr_aa_x    = -9.8;    // Active Area center (-7.8 - 2.0), aligns left edge with 4x4 keycaps
scr_aa_w    = 55.8;    // Viewing window (matches 55.69mm VA / 55.29mm AA)
scr_aa_h    = 15.2;    // Viewing window (matches 15.20mm VA / 14.80mm AA)

// 10x Small Tactile Keys (4 above screen + 4 below-left aligned to screen + 2 fixed function keys on bottom-right)
// Screen AA is 55.8mm wide -> 4 equal columns of 13.95mm so top 4 & bottom-left 4 sit dead-center per UI column
sbtn_scr_pitch = scr_aa_w / 4; // 13.95mm -> X = [-30.725, -16.775, -2.825, +11.125]
sbtn_top_y     = 62.8;         // Top 4 (clears antenna & Line In jack)
sbtn_bot_y     = 35.0;         // Bottom 6 (clears M2 screw bosses at Ymax=31.8)
sbtn_scr_xs    = [for (i = [-1.5 : 1 : 1.5]) scr_aa_x + i * sbtn_scr_pitch];
sbtn_fix_xs    = [27.2, 35.0]; // Bottom-right 2 fixed function keys under speaker (7.8mm pitch, 1.0mm inside visor edge)
sbtn_pts       = concat(
    [for (x = sbtn_scr_xs) [x, sbtn_top_y]],
    [for (x = sbtn_scr_xs) [x, sbtn_bot_y]],
    [for (x = sbtn_fix_xs) [x, sbtn_bot_y]]
);
sbtn_cut_w  = 5.2;
sbtn_cut_h  = 3.8;
sbtn_cut_r  = 0.9;

// 1511 Speaker rotated 90 deg vertically (11.4 x 15.4 mm, 5x7 circular dot-matrix grille)
spk_x       = 32.2;
spk_y       = header_y;
spk_w       = 11.4;
spk_h       = 15.4;

// 4015 Mic positioned between bottom-left 4 screen keys and bottom-right 2 fixed keys (also farther from speaker)
mic_x       = 19.2;
mic_y       = 35.0;
mic_hole_d  = 1.8;

// --- Top Edge Ports (Y = +case_l/2) ---
port_sw_x   = -26.5;
port_usb_x  = -8.0;
port_in_x   = 19.0;    // Clears 4th top small key (flange Xmax=14.425 vs jack Xmin=15.95)
port_out_x  = 30.5;    // 11.5mm TRS jack pitch, clears top-right M2 boss (Xmin=34.6)

// --- 6x M2 Mounting Screws ---
screw_pts = [
    [-37.0,  71.2],
    [ 37.0,  71.2],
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

module top_edge_port_cutouts() {
    y_edge = case_l / 2;
    // Power slide switch (sits inside bottom shell cleanly)
    translate([port_sw_x, y_edge, pcb_bottom_z - 1.5])
        cube([8.4, wall * 3.5, 4.0], center = true);
    // USB-C receptacle (Bottom SMT)
    translate([port_usb_x, y_edge, pcb_bottom_z - 1.7])
        pill_cutout_y(9.8, 4.2, wall * 3.5);
    // Dual 3.5mm TRS audio jacks (Top through-hole, safely above split_z=9.8)
    translate([port_in_x, y_edge, pcb_top_z + 2.6])
        rotate([90, 0, 0]) cylinder(d = 6.5, h = wall * 3.5, center = true);
    translate([port_out_x, y_edge, pcb_top_z + 2.6])
        rotate([90, 0, 0]) cylinder(d = 6.5, h = wall * 3.5, center = true);
}

// ============================================================================
// PART 1: 3D-Printed Top Shell (TE Architectural Deck + Recessed Key-Well)
// Print orientation: Upside-down on flat bezel top face (support-free!)
// ============================================================================

module top_shell() {
    top_h = top_z - split_z;
    difference() {
        union() {
            // Outer architectural shell with crisp 0.5mm micro-chamfer on top perimeter
            difference() {
                translate([0, 0, split_z])
                    arch_box(case_w, case_l, top_h, corner_r, ch_bot = 0, ch_top = 0.5);

                // Hollow interior cavity (leaves exact 1.5mm MX plate under deck_z)
                translate([0, 0, split_z - 0.1])
                    linear_extrude(height = deck_z - plate_t - split_z + 0.1)
                        rrect_2d(case_w - 2 * wall, case_l - 2 * wall, max(0.8, corner_r - wall * 0.6));

                // Interlocking alignment lip (female groove along split edge)
                translate([0, 0, split_z - 0.05])
                    linear_extrude(height = 1.05)
                        rrect_2d(case_w - wall, case_l - wall, max(1.0, corner_r - wall * 0.3));
            }

            // Internal structural features (overlapped 0.4mm into plate underside)
            // 1. 6x M2 Brass Heat-Set Insert Bosses
            for (pt = screw_pts) {
                translate([pt[0], pt[1], pcb_top_z + 0.1])
                    cylinder(d = 4.8, h = deck_z - plate_t - pcb_top_z + 0.4);
            }

            // 2. 1511 Speaker Acoustic Sealing Rim (rotated 90 deg vertically)
            translate([spk_x, spk_y, deck_z - plate_t - 1.2])
                linear_extrude(height = 1.6)
                    difference() {
                        rrect_2d(spk_w + 2.2, spk_h + 2.2, 1.0);
                        rrect_2d(spk_w, spk_h, 0.5);
                    }

            // 3. 4015 Silicone-Boot Mic Retention Collar (between bottom-left 4 screen keys and bottom-right 2 fixed keys)
            translate([mic_x, mic_y, deck_z - plate_t - 2.6])
                cylinder(d = 7.2, h = 3.0);

            // 4. 2.25" Screen Glass Alignment Pocket (left rim merges cleanly into inner wall; right short-edge FPC notch)
            translate([scr_glass_x, header_y, deck_z - plate_t - 2.4])
                linear_extrude(height = 2.8)
                    difference() {
                        translate([-0.3, 0]) rrect_2d(scr_glass_w + 2.6, scr_glass_h + 2.0, 1.0);
                        rrect_2d(scr_glass_w, scr_glass_h, 0.4);
                        translate([scr_glass_w / 2 + 0.5, 0]) square([3.0, 12.0], center = true);
                    }
        }

        // --- Architectural Stepped Front Face Details (TE / OP-XY Style) ---
        // A. Recessed Keypad Deck (0.8mm sunken tray framing the 4x4 glossy black keys)
        translate([0, -29.825, deck_z])
            linear_extrude(height = bezel_rim_h + 0.5)
                rrect_2d(77.2, 77.4, 1.4);

        // B. Recessed Encoder Bar Channel (0.8mm sunken horizontal track for the 4 knobs)
        translate([0, enc_y, deck_z])
            linear_extrude(height = bezel_rim_h + 0.5)
                rrect_2d(77.2, 16.4, 1.4);

        // C. Recessed Full-Width Top Visor Band (unifies 4+6 small keys + 2.25" screen + 5x7 dot grille + mic)
        translate([0, visor_y, deck_z])
            linear_extrude(height = bezel_rim_h + 0.5)
                rrect_2d(visor_w, visor_h, 1.4);

        // D. Subtle Recessed Shadow Seam along the bottom edge of top_shell (0.4mm deep)
        translate([0, 0, split_z - 0.05])
            linear_extrude(height = 0.45)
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

        // 10x Small Tactile Button Cutouts (4 top + 4 bottom-left aligned to screen + 2 bottom-right fixed)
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

        // 4015 Mic Pocket + Acoustic Pinhole
        translate([mic_x, mic_y, deck_z - plate_t - 2.8])
            cylinder(d = 5.0, h = 2.8);
        translate([mic_x, mic_y, deck_z - plate_t / 2])
            cylinder(d = mic_hole_d, h = plate_t + 2.0, center = true);

        // 6x M2 Brass Heat-Set Insert Bores
        for (pt = screw_pts) {
            translate([pt[0], pt[1], pcb_top_z])
                cylinder(d = 3.2, h = 3.3);
        }

        // Top Edge Port Cutouts
        top_edge_port_cutouts();
    }
}

// ============================================================================
// PART 2: 3D-Printed Bottom Shell (Stepped Slim Profile + Tactile Grip + Battery Bay)
// Print orientation: Flat on outer bottom face (support-free!)
// ============================================================================

module bottom_shell() {
    difference() {
        union() {
            // Architectural bottom chassis with 1.8mm angled lower edge taper (looks ultra-slim!)
            arch_box(case_w, case_l, split_z, corner_r, ch_bot = 1.8, ch_top = 0);

            // Male interlocking lip along split line
            translate([0, 0, split_z - 0.4])
                linear_extrude(height = 1.25)
                    difference() {
                        rrect_2d(case_w - wall - 0.3, case_l - wall - 0.3, max(0.8, corner_r - wall * 0.35));
                        rrect_2d(case_w - 2 * wall, case_l - 2 * wall, max(0.6, corner_r - wall * 0.6));
                    }
        }

        // Hollow interior cavity
        translate([0, 0, bottom_floor])
            linear_extrude(height = split_z - bottom_floor + 1.5)
                rrect_2d(case_w - 2 * wall, case_l - 2 * wall, max(0.6, corner_r - wall * 0.6));

        // Top Edge Port Cutouts
        top_edge_port_cutouts();

        // Subtle Tactile Grip Serrations on Lower Left & Right Sidewalls (calculator grip feel)
        for (side = [-1, 1]) {
            for (gy = [-55 : 2.8 : -15]) {
                translate([side * (case_w / 2 - 0.15), gy, 5.8])
                    cube([0.8, 0.9, 5.2], center = true);
            }
        }

        // Geometric TE-style Recessed Rear Panel Accent Grooves (0.35mm deep)
        translate([0, -28.0, -0.05])
            linear_extrude(height = 0.4)
                difference() {
                    rrect_2d(46.0, 62.0, 2.0);
                    rrect_2d(44.8, 60.8, 1.4);
                }

        // Bottom recessed pinhole access for BOOT & RST recovery buttons
        translate([-18.0, 35.0, -0.1]) cylinder(d = 2.0, h = bottom_floor + 0.5);
        translate([-12.0, 35.0, -0.1]) cylinder(d = 2.0, h = bottom_floor + 0.5);

        // 6x M2 Countersunk Screw Holes
        for (pt = screw_pts) {
            translate([pt[0], pt[1], -0.1])
                cylinder(d = 4.4, h = 1.8);
            translate([pt[0], pt[1], -0.1])
                cylinder(d = 2.3, h = pcb_bottom_z + 1.0);
        }
    }

    // Internal PCB Standoffs (overlapped 0.4mm into floor)
    for (pt = screw_pts) {
        translate([pt[0], pt[1], bottom_floor - 0.4])
            difference() {
                cylinder(d = 5.2, h = pcb_bottom_z - bottom_floor + 0.4);
                translate([0, 0, -0.1])
                    cylinder(d = 2.3, h = pcb_bottom_z - bottom_floor + 0.6);
            }
    }

    // Soft-Pack LiPo Battery Cradle (fits 503450 / 603450: 36 x 54 mm)
    bat_w = 37.0;
    bat_l = 55.0;
    bat_y = -28.0;
    translate([0, bat_y, bottom_floor - 0.4])
        linear_extrude(height = 4.6)
            difference() {
                rrect_2d(bat_w + 2.4, bat_l + 2.4, 1.8);
                rrect_2d(bat_w, bat_l, 1.0);
                translate([0, bat_l / 2 + 0.5]) square([10.0, 4.0], center = true);
            }

    // Flanking Anti-Flex Support Ribs
    for (sx = [-25.5, 25.5]) {
        translate([sx, -52.0, bottom_floor - 0.4])
            cube([1.6, 48.0, 4.6], center = false);
    }
}

// ============================================================================
// 2D Plate Projection (DXF Export for EasyEDA / KiCad Coordinate Alignment)
// ============================================================================

module top_plate_2d() {
    difference() {
        rrect_2d(pcb_w, pcb_l, 2.0);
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
        for (pt = screw_pts)
            translate([pt[0], pt[1]]) circle(d = 2.2);
    }
}

// ============================================================================
// Visualization Mockup (Black Stealth + Glossy Black Keycaps + TE Accent Knob)
// ============================================================================

module mockup_internals() {
    // Matte Black PCB
    color([0.08, 0.08, 0.09])
        translate([0, 0, pcb_bottom_z])
            linear_extrude(height = pcb_t)
                rrect_2d(pcb_w, pcb_l, 2.0);

    // 4x Stealth Fluted Knobs (Dark Charcoal, Gunmetal, Slate + 1 TE Burnt Orange)
    kn_colors = [[0.14,0.14,0.16], [0.22,0.22,0.25], [0.34,0.34,0.38], [0.92,0.32,0.08]];
    for (i = [0:3]) {
        color(kn_colors[i])
            translate([col_xs[i], enc_y, deck_z + 0.6])
                cylinder(d = 12.6, h = 7.2);
    }

    // 10x Small Tactile Keycaps (4 top + 4 bottom-left aligned to screen + 2 bottom-right fixed)
    for (pt = sbtn_pts) {
        color([0.16, 0.16, 0.18])
            translate([pt[0], pt[1], deck_z - 1.2])
                linear_extrude(height = 2.6)
                    rrect_2d(sbtn_cut_w - 0.5, sbtn_cut_h - 0.5, 0.6);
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
