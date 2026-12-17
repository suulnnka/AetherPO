// ============================================================================
// AetherPO — 3D-Printable Tactile Controls (Keycaps, Knobs, Small Keycaps)
// ============================================================================
// Mates directly with cad/aetherpo_enclosure.scad (v0.5, 2.25" 76x284, 5+5 keys):
//   - 16x Low-Profile MX Keycap (17.6 x 17.6 x 4.8 mm, Cherry MX cross stem)
//   -  4x Fluted EC11 Rotary Knob (Ø12.6 x 7.2 mm, Ø6mm D-shaft, 28 flutes)
//   - 10x Enlarged Captive Tactile Keycap (10.0 x 5.2 mm cap, 12.0 x 7.2 mm flange)
//
// All parts are oriented for 100% SUPPORT-FREE 3D printing (MJF PA12 / SLA /
// FDM 0.4mm nozzle, recommended 0.12mm layer height for FDM).
// ============================================================================

part = "preview"; // Options: "keycap_mx", "knob_ec11", "small_keycap", "set_all", "preview"

$fn = 64;

// --- Shared Tolerance Tuning (default tuned for MJF PA12 / SLA / tuned FDM) ---
// If a press-fit feels too tight on your printer, increase fit_tol by +0.05.
fit_tol = 0.0;

// --- 1. Low-Profile MX Keycap Parameters (print qty: 16) ---
kc_base_w    = 17.6;   // Fits 19.05mm MX pitch with 1.45mm clean gap
kc_top_w     = 15.2;   // Sleek TE / Braun architectural taper
kc_h         = 4.8;    // Low-profile height (matches Outemu MX low-profile switches)
kc_base_r    = 1.5;
kc_top_r     = 1.2;
kc_wall      = 1.25;   // Inner skirt ~15.1mm clears 13.8mm MX switch housing
kc_top_t     = 1.3;    // Rigid opaque top deck
kc_chamfer   = 0.55;   // Crisp top-edge bevel
kc_stem_d    = 5.5;    // Standard MX stem outer cylinder
kc_cross_len = 4.25 + fit_tol; // MX cross span (nominal 4.10mm)
kc_cross_tx  = 1.30 + fit_tol; // MX cross horizontal slot thickness (nominal 1.17mm)
kc_cross_ty  = 1.35 + fit_tol; // MX cross vertical slot thickness (nominal 1.32mm)
kc_stem_ext  = 0.0;    // 0.0 = flush with skirt bottom (100% support-free!)

// --- 2. Fluted EC11 Rotary Knob Parameters (print qty: 4) ---
// Recommended colors: Obsidian Black, Gunmetal, Warm Titanium, + 1 Burnt Orange
kn_od        = 12.6;   // <= 13.5mm for comfortable grip on 19.05mm pitch
kn_h         = 7.2;    // Low-profile TE-style cylinder
kn_chamfer   = 0.55;   // Top perimeter chamfer
kn_flutes    = 28;     // Fine vertical grip flutes
kn_flute_d   = 0.80;   // Flute cutter diameter
kn_flute_in  = 0.22;   // Flute cut depth into perimeter
kn_shaft     = "D";    // "D" = Ø6.0mm D-shaft (flat 4.5mm), "T18" = Ø6.0mm knurled spline
kn_bore_d    = 6.25 + fit_tol; // Snug push-fit on nominal 6.0mm EC11 shaft
kn_d_flat    = 4.70 + fit_tol; // Flat distance from opposite bore wall (nominal 4.5mm)
kn_bore_h    = 5.6;    // Leaves 1.6mm solid top cap
kn_ind_w     = 0.8;    // Recessed 12-o'clock indicator line (for optional white paint fill)
kn_ind_l     = 3.6;
kn_ind_dep   = 0.45;

// --- 3. Enlarged Captive Small Tactile Keycap Parameters (print qty: 10) ---
// Sized for v0.3 sbtn cutout 10.6 x 5.8 mm (R=1.2), plate_t=1.5mm, plate_gap=3.5mm
// Change sw_h = 2.0 if using 3x4x2.0mm SMD switches instead of C318884 (H=1.5mm).
sw_h         = 1.5;    // BOM default: C318884 (TS-1187A-B-A-B, H=1.5mm)
plate_gap    = 3.5;
plate_t      = 1.5;
sb_flange_w  = 12.0;   // Captive retention flange (overhangs 10.6mm cutout by 0.7mm/side)
sb_flange_l  = 7.2;    // Captive retention flange (overhangs 5.8mm cutout by 0.7mm/side)
sb_flange_r  = 1.3;
sb_flange_h  = plate_gap - sw_h - 0.15; // 1.85mm (0.15mm play, zero pre-load)
sb_cap_w     = 10.0;   // 0.30mm clearance per side inside 10.6mm cutout
sb_cap_l     = 5.2;    // 0.30mm clearance per side inside 5.8mm cutout
sb_cap_r     = 1.0;
sb_protrude  = 1.4;    // Protrudes 1.4mm above deck_z (0.4mm proud of outer bezel rim)
sb_cap_h     = plate_t + sb_protrude;   // 2.9mm
sb_chamfer   = 0.35;

// ============================================================================
// Helper Primitives
// ============================================================================

module rrect_2d(w, l, r) {
    offset(r = r)
        square([w - 2 * r, l - 2 * r], center = true);
}

// ============================================================================
// PART 1: Low-Profile MX Keycap (prints upside-down: Z=0 is flat top face)
// ============================================================================

module keycap_mx() {
    cavity_h = kc_h - kc_top_t;
    difference() {
        union() {
            // Outer sculpted shell (upside-down: top face at Z=0, skirt bottom at Z=kc_h)
            difference() {
                hull() {
                    linear_extrude(height = 0.01)
                        rrect_2d(kc_top_w - 2 * kc_chamfer, kc_top_w - 2 * kc_chamfer, max(0.4, kc_top_r - kc_chamfer * 0.5));
                    translate([0, 0, kc_chamfer])
                        linear_extrude(height = 0.01)
                            rrect_2d(kc_top_w, kc_top_w, kc_top_r);
                    translate([0, 0, kc_h - 0.01])
                        linear_extrude(height = 0.01)
                            rrect_2d(kc_base_w, kc_base_w, kc_base_r);
                }

                // Hollow inner skirt cavity (leaves kc_top_t solid deck at bottom Z=0..kc_top_t)
                hull() {
                    translate([0, 0, kc_top_t])
                        linear_extrude(height = 0.01)
                            rrect_2d(kc_top_w - 2 * kc_wall, kc_top_w - 2 * kc_wall, max(0.3, kc_top_r - 0.6));
                    translate([0, 0, kc_h + 0.1])
                        linear_extrude(height = 0.01)
                            rrect_2d(kc_base_w - 2 * kc_wall, kc_base_w - 2 * kc_wall, max(0.4, kc_base_r - 0.7));
                }
            }

            // Central Cherry MX stem cylinder (overlapped 0.4mm into top deck)
            translate([0, 0, kc_top_t - 0.4])
                cylinder(d = kc_stem_d, h = cavity_h + kc_stem_ext + 0.4, $fn = 40);
        }

        // Cherry MX cross slot
        translate([0, 0, kc_top_t]) {
            linear_extrude(height = cavity_h + kc_stem_ext + 0.5) {
                square([kc_cross_len, kc_cross_tx], center = true);
                square([kc_cross_ty, kc_cross_len], center = true);
            }
            // Subtle entry lead-in chamfer at open end of cross
            translate([0, 0, cavity_h + kc_stem_ext - 0.3])
                linear_extrude(height = 0.5, scale = 1.18) {
                    square([kc_cross_len, kc_cross_tx], center = true);
                    square([kc_cross_ty, kc_cross_len], center = true);
                }
        }
    }
}

// ============================================================================
// PART 2: Fluted EC11 Rotary Knob (prints upside-down: Z=0 is flat top face)
// ============================================================================

module knob_ec11() {
    difference() {
        // Main fluted cylinder with chamfered top face (at Z=0)
        difference() {
            union() {
                // Top chamfered cone (overlapped 0.02mm into body to avoid coplanar seam)
                cylinder(d1 = kn_od - 2 * kn_chamfer, d2 = kn_od, h = kn_chamfer + 0.02);
                // Cylindrical body
                translate([0, 0, kn_chamfer])
                    cylinder(d = kn_od, h = kn_h - kn_chamfer);
            }
            // 28 vertical grip flutes around perimeter (stop cleanly above bottom edge & top chamfer)
            for (i = [0 : kn_flutes - 1]) {
                rotate([0, 0, i * 360 / kn_flutes])
                    translate([kn_od / 2 + kn_flute_d / 2 - kn_flute_in, 0, kn_chamfer + 0.25])
                        cylinder(d = kn_flute_d, h = kn_h - kn_chamfer - 0.5, $fn = 16);
            }
        }

        // Recessed 12-o'clock indicator pointer slot on top face (Z=0..kn_ind_dep, +Y side aligned to D-flat)
        translate([0, kn_od / 2 - kn_chamfer - kn_ind_l / 2 - 0.55, (kn_ind_dep - 0.1) / 2])
            cube([kn_ind_w, kn_ind_l, kn_ind_dep + 0.1], center = true);

        // Shaft bore (opens upward at Z = kn_h)
        bore_z0 = kn_h - kn_bore_h;
        translate([0, 0, bore_z0]) {
            if (kn_shaft == "D") {
                // D-shaft: Ø6.0mm bore with flat on +Y side (aligned with indicator)
                flat_y = kn_d_flat - kn_bore_d / 2;
                linear_extrude(height = kn_bore_h + 0.5)
                    difference() {
                        circle(d = kn_bore_d, $fn = 48);
                        translate([0, flat_y + kn_bore_d / 2])
                            square([kn_bore_d + 2, kn_bore_d], center = true);
                    }
            } else {
                // T18 knurled spline approximation (press-fit round bore)
                cylinder(d = kn_bore_d - 0.15, h = kn_bore_h + 0.5, $fn = 36);
            }
            // Bottom entry lead-in chamfer for easy press-fit
            translate([0, 0, kn_bore_h - 0.6])
                cylinder(d1 = kn_bore_d, d2 = kn_bore_d + 1.0, h = 0.7, $fn = 48);
        }
    }
}

// ============================================================================
// PART 3: Captive Small Tactile Keycap (prints flange-down: Z=0 is flange base)
// ============================================================================

module small_keycap() {
    union() {
        // Anti-fallout captive flange (rests above SMD tactile switch actuator)
        linear_extrude(height = sb_flange_h)
            rrect_2d(sb_flange_w, sb_flange_l, sb_flange_r);

        // Exposed rectangular button plunger with crisp top chamfer
        translate([0, 0, sb_flange_h - 0.2])
            hull() {
                linear_extrude(height = 0.01)
                    rrect_2d(sb_cap_w, sb_cap_l, sb_cap_r);
                translate([0, 0, sb_cap_h + 0.2 - sb_chamfer])
                    linear_extrude(height = 0.01)
                        rrect_2d(sb_cap_w, sb_cap_l, sb_cap_r);
                translate([0, 0, sb_cap_h + 0.2 - 0.01])
                    linear_extrude(height = 0.01)
                        rrect_2d(sb_cap_w - 2 * sb_chamfer, sb_cap_l - 2 * sb_chamfer, max(0.3, sb_cap_r - sb_chamfer * 0.5));
            }
    }
}

// ============================================================================
// Complete Print-Bed Plate (16x MX Keycaps + 4x EC11 Knobs + 10x Small Keycaps)
// ============================================================================

module controls_plate_all() {
    // 4x4 = 16 MX Keycaps (21mm bed spacing)
    for (ix = [0:3]) for (iy = [0:3]) {
        translate([(ix - 1.5) * 21.0, (iy - 1.5) * 21.0 - 14.0, 0])
            keycap_mx();
    }
    // 4x EC11 Knobs (17mm spacing above keycaps)
    for (ix = [0:3]) {
        translate([(ix - 1.5) * 17.0, 36.0, 0])
            knob_ec11();
    }
    // 2x5 = 10 Enlarged Small Keycaps (15.0 x 10.5 mm spacing at top; 5+5 below screen)
    for (ix = [0:4]) for (iy = [0:1]) {
        translate([(ix - 2.0) * 15.0, 52.0 + iy * 10.5, 0])
            small_keycap();
    }
}

// ============================================================================
// Entry Point
// ============================================================================

if (part == "keycap_mx") {
    keycap_mx();
} else if (part == "knob_ec11") {
    knob_ec11();
} else if (part == "small_keycap") {
    small_keycap();
} else if (part == "set_all") {
    controls_plate_all();
} else {
    // Showcase preview (upright orientation)
    color([0.08, 0.08, 0.10])
        translate([-22, 0, kc_h]) rotate([180, 0, 0]) keycap_mx();
    color([0.92, 0.32, 0.08])
        translate([0, 0, kn_h]) rotate([180, 0, 0]) knob_ec11();
    color([0.20, 0.20, 0.24])
        translate([20, 0, 0]) small_keycap();
}
