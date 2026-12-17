// ============================================================================
// AetherPO — TE / OP-XY / Braun Stepped-Hood Black Stealth Enclosure (v0.5)
// ============================================================================
// Design Language & v0.5 Upgrades (Option A — Raised Screen Plateau):
//   - Razor-thin 13.0mm lower/mid body (4x4 keypad + 4x EC11 + 5+5 buttons),
//     2.6mm thinner than v0.4 and 3.8mm thinner than v0.2!
//   - Crisp 45-degree architectural step (+3.0mm) raising the upper screen &
//     speaker hood to 16.0mm — still 1.5mm BELOW keycaps (17.5mm) and 4.0mm
//     BELOW knobs (20.0mm), so overall pocket height does NOT increase!
//   - Compact 84.4 x 160.0 mm footprint with C-notched PCB placing the 802050
//     LiPo (8x20x50mm, ~850mAh) directly behind the raised 2.25" TFT with a
//     generous 1.54mm Z gap (0.5mm insulating sheet + 1.04mm swelling margin)
//   - All 3 I/O ports stay on the TOP edge (USB-C, Line In/Sync, Line Out)
//     and ALL 6 M2 mounting screws clamp the PCB directly
//   - Enlarged 5+5 calculator-style tactile keys below screen (10.0 x 5.2 mm cap;
//     4+4 screen-aligned softkeys + ON power soft-latch + SHIFT)
//   - Centered countersunk 4015 mic pinhole at exact crosshair between [F4/S4] & [ON/SHIFT]
//   - Print note: MJF PA12 / SLA recommended (no supports needed on powder bed);
//     for FDM, print upside-down with a thin 3.0mm support under the lower deck.
// ============================================================================

part = "assembly"; // Options: "top", "bottom", "assembly", "plate_2d"

$fn = 48;

// --- Global Architectural Envelope ---
case_w       = 84.4;   // Scientific calculator width (X = -42.2 .. +42.2)
case_l       = 160.0;  // Compact calculator length (Y = -80.0 .. +80.0)
corner_r     = 2.2;    // Tight TE / OP-XY architectural corner radius
wall         = 2.0;    // Crisp 2.0mm precision wall

// --- Z-Axis Stack-up (Z = 0 at outer bottom) ---
bottom_floor     = 1.6;
pcb_bottom_z     = 5.6;    // 4.0mm clearance under PCB (USB-C 3.16mm / ESP32-S3 3.10mm / trimmed pins)
pcb_t            = 1.6;
pcb_top_z        = pcb_bottom_z + pcb_t; // 7.2 mm
plate_gap        = 3.5;    // Standard MX plate clearance
plate_t          = 1.5;    // 1.5mm integrated MX switch plate
deck_z           = pcb_top_z + plate_gap + plate_t; // 12.2 mm lower/mid recessed deck surface
bezel_rim_h      = 0.8;    // Raised framing rim on lower/mid body
top_z_low        = deck_z + bezel_rim_h; // 13.0 mm lower/mid outer bezel top!
step_h           = 3.0;    // Crisp +3.0mm architectural step for upper screen hood
top_z_high       = top_z_low + step_h;   // 16.0 mm raised screen hood outer top
deck_z_high      = top_z_high - 1.0;     // 15.0 mm raised screen visor tray deck
plate_bot_z_low  = deck_z - plate_t;     // 10.7 mm
plate_bot_z_high = deck_z_high - plate_t;// 13.5 mm (2.25" LCD sits Z=11.14..13.50 -> 1.54mm above 802050!)
split_z          = 6.2;    // Clean split line inside PCB thickness (USB-C below, 3.5mm jacks above)

// --- 45-Degree Stepped Transition Ramp ---
ramp_y0      = 45.0;   // Lower 13.0mm deck ends here
ramp_y1      = 48.0;   // Upper 16.0mm screen hood starts here (3.0mm run / 3.0mm rise = 45 deg)

// --- C-Notched Main PCB (80.0 x 154.6 mm, left-edge cutout behind 2.25" screen for 802050) ---
pcb_w        = 80.0;   // X = -40.0 .. +40.0
pcb_l        = 154.6;  // Y = -77.3 .. +77.3
pcb_cut_xmax =  14.6;  // Cutout spans X = [-40.0, +14.6], Y = [+44.6, +69.3]
pcb_cut_ymin =  44.6;
pcb_cut_ymax =  69.3;  // Leaves 8.0mm solid top bridge (Y = 69.3..77.3) for USB-C & top-left screw

// --- Key Grid (4 cols x 4 rows, MX 19.05mm pitch) ---
pitch  = 19.05;
col_xs = [-1.5 * pitch, -0.5 * pitch, 0.5 * pitch, 1.5 * pitch];
row_ys = [-4.25, -23.30, -42.35, -61.40];
mx_cutout = 14.0;

// --- 4x EC11 Encoders (Aligned with 4 Key Columns, non-clickable) ---
enc_y       = 15.6;
enc_hole_d  = 7.6;

// --- Raised Screen Visor Band (2.25" TFT + 5x7 Speaker on 15.0mm/16.0mm hood) ---
header_y    = 56.8;    // Screen & speaker vertical center
visor_y     = 56.8;    // Upper visor spans Y = [48.2, 65.4]
visor_w     = 77.2;
visor_h     = 17.2;

// 2.25" ST7789P3 bare panel: Glass 62.5 x 17.9 x 2.36 mm, Active Area 55.29 x 14.80 mm
// Narrow bezel (1.61mm) on Left (-X), COG/FPC chin (5.60mm) on Right (+X) -> AA center is 2.0mm left of glass center
scr_glass_x = -7.8;    // Glass spans X = [-39.05, +23.45], Y = [47.85, 65.75]
scr_glass_w = 62.5;
scr_glass_h = 17.9;
scr_aa_x    = -9.8;    // Active Area center (-7.8 - 2.0), aligns left edge with 4x4 keycaps
scr_aa_w    = 55.8;    // Viewing window (matches 55.69mm VA / 55.29mm AA)
scr_aa_h    = 15.2;    // Viewing window (matches 15.20mm VA / 14.80mm AA)

// --- 10x Enlarged Tactile Keys (5+5 layout on dedicated lower deck tray, Y = [28.9, 44.7]) ---
btn_tray_y     = 36.8;
btn_tray_h     = 15.8;
sbtn_scr_pitch = scr_aa_w / 4; // 13.95mm -> X = [-30.725, -16.775, -2.825, +11.125]
sbtn_scr_xs    = [for (i = [-1.5 : 1 : 1.5]) scr_aa_x + i * sbtn_scr_pitch];
sbtn_pwr_x     = 32.2;         // Aligned with vertical 1511 speaker center
sbtn_r1_y      = 41.2;         // Upper row: F1, F2, F3, F4, ON
sbtn_r2_y      = 32.8;         // Lower row: S1, S2, S3, S4, SHIFT (clears mid M2 boss Ymax=28.8)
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
mic_y       = 37.0;
mic_hole_d  = 1.8;
mic_dish_d  = 3.4;     // Subtle 0.35mm shallow countersunk acoustic dish (TE / OP-1 style)

// --- 802050 LiPo Battery Bay (recessed behind raised 2.25" screen via PCB cutout) ---
// 802050 nominal: 8.0 x 20.0 x 50.0 mm (max ~52mm w/ protection board)
bat_x       = -13.1;   // Bay inner X = [-39.2, +13.0]
bat_y       = 56.95;   // Bay inner Y = [+46.2, +67.7]
bat_w       = 52.2;
bat_l       = 21.5;
bat_wall    = 1.4;

// --- Top Edge I/O Ports (Y = +case_l/2 = +80.0, all 3 cleanly on top!) ---
port_usb_x  = -8.0;    // USB-C 16P (Bottom SMT on 8.0mm top PCB bridge)
port_in_x   = 18.5;    // Line In / PO-33 Sync 3.5mm TRS (Top THT, ample headroom under 13.5mm raised hood!)
port_out_x  = 30.0;    // Line Out 3.5mm TRS (Top THT, 11.5mm pitch, clears top-right M2 boss X=34.6)

// --- 6x M2 Mounting Screws (ALL 6 clamp the PCB!) ---
screw_pts = [
    [-37.0,  74.8],
    [ 37.0,  74.8],
    [-37.0,  26.4],
    [ 37.0,  26.4],
    [-37.0, -74.5],
    [ 37.0, -74.5]
];

// ============================================================================
// Helper Primitives
// ============================================================================

module rrect_2d(w, l, r) {
    offset(r = r)
        square([w - 2 * r, l - 2 * r], center = true);
}

// Rectangle with rounded back (+Y) corners and crisp front (-Y) edge
module hood_slice_2d(w, y0, y1, r_back) {
    hull() {
        translate([0, y0 + 0.05]) square([w, 0.1], center = true);
        translate([-(w / 2 - r_back), y1 - r_back]) circle(r = r_back);
        translate([ (w / 2 - r_back), y1 - r_back]) circle(r = r_back);
    }
}

// C-notched PCB 2D outline (left-edge cutout for 802050 battery behind screen)
module pcb_outline_2d() {
    difference() {
        rrect_2d(pcb_w, pcb_l, 2.0);
        translate([(-pcb_w / 2 - 2 + pcb_cut_xmax) / 2, (pcb_cut_ymin + pcb_cut_ymax) / 2])
            square([pcb_cut_xmax - (-pcb_w / 2 - 2), pcb_cut_ymax - pcb_cut_ymin], center = true);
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

module top_edge_port_cutouts() {
    y_edge = case_l / 2;
    // USB-C receptacle (Bottom SMT, cleanly below split_z=6.2 -> inside bottom shell)
    translate([port_usb_x, y_edge, pcb_bottom_z - 1.6])
        pill_cutout_y(9.8, 4.2, wall * 3.5);
    // Dual 3.5mm TRS audio jacks (Top through-hole, safely above split_z=6.2 -> inside top shell)
    translate([port_in_x, y_edge, pcb_top_z + 2.5])
        rotate([90, 0, 0]) cylinder(d = 6.2, h = wall * 3.5, center = true);
    translate([port_out_x, y_edge, pcb_top_z + 2.5])
        rotate([90, 0, 0]) cylinder(d = 6.2, h = wall * 3.5, center = true);
}

// ============================================================================
// PART 1: 3D-Printed Top Shell (13.0mm Slim Body + 45-deg Stepped 16.0mm Hood)
// ============================================================================

module top_shell() {
    ch_top = 0.4;
    y_top = case_l / 2;
    in_w = case_w - 2 * wall;
    in_r = max(0.8, corner_r - wall * 0.6);

    difference() {
        union() {
            difference() {
                union() {
                    // 1. Lower/mid full-length 13.0mm architectural shell (Z = 6.2..13.0)
                    translate([0, 0, split_z])
                        arch_box(case_w, case_l, top_z_low - split_z, corner_r, ch_bot = 0, ch_top = ch_top);

                    // 2. Raised 16.0mm upper screen hood with seamless 45-deg front transition ramp
                    hull() {
                        // Embed base slightly below lower chamfer so side & back walls join seamlessly
                        translate([0, 0, top_z_low - ch_top - 0.1])
                            linear_extrude(height = 0.01)
                                hood_slice_2d(case_w, ramp_y0, y_top, corner_r);
                        translate([0, 0, top_z_high - ch_top])
                            linear_extrude(height = 0.01)
                                hood_slice_2d(case_w, ramp_y1, y_top, corner_r);
                        translate([0, 0, top_z_high - 0.01])
                            linear_extrude(height = 0.01)
                                hood_slice_2d(case_w - 2 * ch_top, ramp_y1 + ch_top, y_top - ch_top, max(0.4, corner_r - ch_top * 0.4));
                    }
                }

                // Hollow interior cavity under lower/mid deck (Z = 6.2..10.7)
                translate([0, 0, split_z - 0.1])
                    linear_extrude(height = plate_bot_z_low - split_z + 0.1)
                        rrect_2d(in_w, case_l - 2 * wall, in_r);

                // Extra headroom interior cavity under raised 16.0mm screen hood (Z = 10.5..13.5)
                // Sloped front matches external 45-deg ramp while keeping >= 2.0mm wall thickness
                hull() {
                    translate([0, 0, plate_bot_z_low - 0.2])
                        linear_extrude(height = 0.01)
                            hood_slice_2d(in_w, ramp_y0 + 0.2, y_top - wall, in_r);
                    translate([0, 0, plate_bot_z_high])
                        linear_extrude(height = 0.01)
                            hood_slice_2d(in_w, ramp_y1 - 0.4, y_top - wall, in_r);
                }

                // Interlocking alignment lip (female groove along split edge)
                translate([0, 0, split_z - 0.05])
                    linear_extrude(height = 0.95)
                        rrect_2d(case_w - wall, case_l - wall, max(1.0, corner_r - wall * 0.3));
            }

            // Internal structural features (overlapped 0.4mm into plate underside)
            // 1. 6x M2 Brass Heat-Set Insert Bosses (top 2 rise to plate_bot_z_high=13.5)
            for (i = [0 : len(screw_pts) - 1]) {
                pt = screw_pts[i];
                ceil_z = (i < 2) ? plate_bot_z_high : plate_bot_z_low;
                translate([pt[0], pt[1], pcb_top_z + 0.1])
                    cylinder(d = 4.8, h = ceil_z - pcb_top_z + 0.4);
            }

            // 2. 1511 Speaker Acoustic Sealing Rim (on raised 13.5mm hood underside)
            translate([spk_x, spk_y, plate_bot_z_high - 1.4])
                linear_extrude(height = 1.8)
                    difference() {
                        rrect_2d(spk_w + 2.2, spk_h + 2.2, 1.0);
                        rrect_2d(spk_w, spk_h, 0.5);
                    }

            // 3. 4015 Silicone-Boot Mic Retention Collar (on lower 10.7mm plate underside)
            translate([mic_x, mic_y, plate_bot_z_low - 2.6])
                cylinder(d = 7.0, h = 3.0);

            // 4. 2.25" Screen Glass Alignment Pocket (on raised 13.5mm hood underside; right short-edge FPC notch)
            translate([scr_glass_x, header_y, plate_bot_z_high - 2.4])
                linear_extrude(height = 2.8)
                    difference() {
                        translate([-0.3, 0]) rrect_2d(scr_glass_w + 2.6, scr_glass_h + 2.0, 1.0);
                        rrect_2d(scr_glass_w, scr_glass_h, 0.4);
                        translate([scr_glass_w / 2 + 0.5, 0]) square([3.0, 12.0], center = true);
                    }
        }

        // --- Architectural Stepped Front Face Details (TE / OP-XY / Braun Style) ---
        // A. Recessed Keypad Deck (0.8mm sunken tray framing the 4x4 glossy black keys)
        translate([0, -32.825, deck_z])
            linear_extrude(height = bezel_rim_h + 0.5)
                rrect_2d(77.2, 77.4, 1.4);

        // B. Recessed Encoder Bar Channel (0.8mm sunken horizontal track for the 4 knobs)
        translate([0, enc_y, deck_z])
            linear_extrude(height = bezel_rim_h + 0.5)
                rrect_2d(77.2, 16.4, 1.4);

        // C. Recessed 5+5 Function Button Tray (0.8mm sunken tray on lower 13.0mm deck)
        translate([0, btn_tray_y, deck_z])
            linear_extrude(height = bezel_rim_h + 0.5)
                rrect_2d(77.2, btn_tray_h, 1.4);

        // D. Recessed Upper Screen & Speaker Visor Band (1.0mm sunken tray on raised 16.0mm hood)
        translate([0, visor_y, deck_z_high])
            linear_extrude(height = top_z_high - deck_z_high + 0.5)
                rrect_2d(visor_w, visor_h, 1.4);

        // E. Subtle Recessed Shadow Seam along the bottom edge of top_shell (0.35mm deep)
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

        // 10x Enlarged Tactile Button Cutouts (5+5 on lower deck)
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

        // 2.25" ST7789P3 Screen Viewing Window (on raised 15.0mm deck)
        translate([scr_aa_x, header_y, deck_z_high - plate_t / 2])
            linear_extrude(height = plate_t + 2.0, center = true)
                rrect_2d(scr_aa_w, scr_aa_h, 0.6);

        // Dieter Rams / TE Precision 5x7 Vertical Circular Dot-Matrix Speaker Grille (on raised deck)
        for (ix = [-2:2]) {
            for (iy = [-3:3]) {
                translate([spk_x + ix * 2.1, spk_y + iy * 2.1, deck_z_high - plate_t / 2])
                    cylinder(d = 1.2, h = plate_t + 2.0, center = true, $fn = 20);
            }
        }

        // 4015 Mic Pocket + Acoustic Pinhole + Shallow Countersunk Dish (on lower deck)
        translate([mic_x, mic_y, plate_bot_z_low - 2.8])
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

        // Top Edge Port Cutouts
        top_edge_port_cutouts();
    }
}

// ============================================================================
// PART 2: 3D-Printed Bottom Shell (Ultra-Slim Profile + Grip + Battery Cradle)
// Print orientation: Flat on outer bottom face (support-free!)
// ============================================================================

module bottom_shell() {
    difference() {
        union() {
            // Ultra-slim bottom chassis with 1.2mm angled lower edge taper
            arch_box(case_w, case_l, split_z, corner_r, ch_bot = 1.2, ch_top = 0);

            // Male interlocking lip along split line
            translate([0, 0, split_z - 0.3])
                linear_extrude(height = 1.1)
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
            for (gy = [-58 : 2.8 : -18]) {
                translate([side * (case_w / 2 - 0.15), gy, 3.6])
                    cube([0.8, 0.9, 3.2], center = true);
            }
        }

        // Geometric TE-style Recessed Rear Panel Accent Grooves (0.35mm deep)
        translate([0, -32.8, -0.05])
            linear_extrude(height = 0.4)
                difference() {
                    rrect_2d(46.0, 62.0, 2.0);
                    rrect_2d(44.8, 60.8, 1.4);
                }

        // Bottom recessed pinhole access for BOOT & RST recovery buttons
        translate([-2.0, 35.0, -0.1]) cylinder(d = 2.0, h = bottom_floor + 0.5);
        translate([ 4.0, 35.0, -0.1]) cylinder(d = 2.0, h = bottom_floor + 0.5);

        // 6x M2 Countersunk Screw Holes
        for (pt = screw_pts) {
            translate([pt[0], pt[1], -0.1])
                cylinder(d = 4.4, h = 1.8);
            translate([pt[0], pt[1], -0.1])
                cylinder(d = 2.3, h = pcb_bottom_z + 1.0);
        }
    }

    // Internal PCB Standoffs (ALL 6 rise to pcb_bottom_z=5.6mm and clamp the PCB)
    for (pt = screw_pts) {
        translate([pt[0], pt[1], bottom_floor - 0.4])
            difference() {
                cylinder(d = 5.2, h = pcb_bottom_z - bottom_floor + 0.4);
                translate([0, 0, -0.1])
                    cylinder(d = 2.3, h = pcb_bottom_z - bottom_floor + 0.6);
            }
    }

    // 802050 LiPo Battery Cradle (inner 52.2 x 21.5 mm at (-13.1, +56.95), behind raised 2.25" screen)
    translate([bat_x, bat_y, bottom_floor - 0.4])
        linear_extrude(height = 4.4)
            difference() {
                rrect_2d(bat_w + 2 * bat_wall, bat_l + 2 * bat_wall, 1.4);
                rrect_2d(bat_w, bat_l, 0.8);
                translate([-bat_w / 2 - bat_wall - 0.5, 0])
                    square([2.0, bat_l + 4.0], center = true);
                // Battery lead wire pass-through notch on bottom edge (toward TP4056)
                translate([14.0, -bat_l / 2 - bat_wall / 2])
                    square([10.0, bat_wall + 1.5], center = true);
            }

    // Slim Anti-Flex Support Ribs under 4x4 MX grid (placed cleanly between switch columns)
    for (sx = [-19.05, 0.0, 19.05]) {
        translate([sx - 0.7, -64.0, bottom_floor - 0.4])
            cube([1.4, 62.0, 2.8], center = false);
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
        for (pt = screw_pts)
            translate([pt[0], pt[1]]) circle(d = 2.2);
    }
}

// ============================================================================
// Visualization Mockup (Black Stealth + Glossy Black Keycaps + TE Accents)
// ============================================================================

module mockup_internals() {
    // Matte Black C-Notched PCB
    color([0.08, 0.08, 0.09])
        translate([0, 0, pcb_bottom_z])
            linear_extrude(height = pcb_t)
                pcb_outline_2d();

    // 802050 Silver LiPo Pouch Battery nested in PCB cutout behind raised screen (50 x 20 x 8 mm)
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

    // 10x Enlarged Tactile Keycaps (5+5 on lower deck; index 4 = ON burnt orange, 9 = SHIFT warm slate)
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
    rotate([180, 0, 0]) translate([0, 0, -top_z_high]) top_shell();
} else if (part == "bottom") {
    bottom_shell();
} else if (part == "plate_2d") {
    top_plate_2d();
} else {
    color([0.11, 0.11, 0.12]) bottom_shell();
    color([0.14, 0.14, 0.16]) top_shell();
    mockup_internals();
}
