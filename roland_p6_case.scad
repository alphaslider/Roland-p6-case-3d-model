// ============================================================================
// Roland P-6 Creative Sampler — 2-Piece Studio Tray & Travel Lid
// Device Specs: 188mm (W) x 106mm (D) x 37mm (H)
// Includes slip-over lid with inset/embossed "P-6" lettering
// ============================================================================

$fn = 36;

// --- Device & Tolerance Parameters (mm) ---
p6_w          = 188.0;
p6_d          = 106.0;
p6_h_total    = 37.0;  // Includes knobs & rubber feet
chassis_h     = 26.5;  // Height of lower body up to face panel

fit_tol       = 0.6;   // Inner tray clearance per side
wall_t        = 2.4;   // Tray wall thickness
floor_t       = 2.4;   // Tray bottom thickness
corner_r      = 4.0;   // Outer corner fillet radius

lid_tol       = 0.35;  // Slip fit between tray and lid
lid_wall      = 2.0;   // Lid wall thickness
lid_top_t     = 2.2;   // Lid roof thickness (keep >= 2.2mm for 1.0mm lettering)
knob_air_gap  = 1.5;   // Clearance above 37mm knob height
lid_overlap   = 14.5;  // How far lid skirt overlaps onto tray

// --- Big Lid Lettering Controls ---
lid_text       = "P-6";
lid_font       = "Liberation Sans:style=Bold"; // Fallback: "DejaVu Sans:style=Bold"
lid_text_size  = 34.0;   // Large face-spanning height (mm)
lid_text_depth = 1.0;    // Depth/height of letters (mm)
lid_text_mode  = "badge"; // "deboss" (inset), "emboss" (raised), or "badge" (recessed pocket + raised text)

// --- Derived Dimensions ---
tray_in_w  = p6_w + 2 * fit_tol;
tray_in_d  = p6_d + 2 * fit_tol;
tray_out_w = tray_in_w + 2 * wall_t;
tray_out_d = tray_in_d + 2 * wall_t;
tray_out_h = floor_t + chassis_h;

lid_in_w   = tray_out_w + 2 * lid_tol;
lid_in_d   = tray_out_d + 2 * lid_tol;
lid_out_w  = lid_in_w + 2 * lid_wall;
lid_out_d  = lid_in_d + 2 * lid_wall;
lid_in_h   = (p6_h_total - chassis_h) + knob_air_gap + lid_overlap;
lid_out_h  = lid_in_h + lid_top_t;

// --- Helper Module: Rounded Box ---
module rounded_box(w, d, h, r) {
    hull() {
        for (x = [r, w - r], y = [r, d - r]) {
            translate([x, y, 0]) cylinder(r = r, h = h);
        }
    }
}

// ============================================================================
// PART 1: STUDIO TRAY (BOTTOM CASE)
// ============================================================================
module p6_tray() {
    difference() {
        // Outer shell
        rounded_box(tray_out_w, tray_out_d, tray_out_h, corner_r);

        // Main inner pocket for P-6 chassis
        translate([wall_t, wall_t, floor_t])
            rounded_box(tray_in_w, tray_in_d, chassis_h + 1, max(1.5, corner_r - wall_t));

        // Rear I/O bay cutout (POWER switch, USB-C, MIDI IN/OUT)
        translate([20.0, tray_out_d - wall_t - 1, floor_t + 11.0])
            cube([tray_out_w - 40.0, wall_t + 2, chassis_h]);

        // Front/Top I/O bay cutout (SYNC IN/OUT, MIX IN/OUT, ergonomic palm access)
        translate([22.0, -1, floor_t + 11.0])
            cube([tray_out_w - 44.0, wall_t + 2, chassis_h]);

        // Bottom ventilation & finger push-out slot
        translate([tray_out_w * 0.25, tray_out_d * 0.25, -1])
            rounded_box(tray_out_w * 0.5, tray_out_d * 0.5, floor_t + 2, 6.0);
    }

    // Subtle friction-fit snap nubs on left & right walls for lid retention
    for (x_pos = [-0.45, tray_out_w], y_pos = [14.0, tray_out_d - 30.0]) {
        translate([x_pos, y_pos, tray_out_h - 6.0])
            cube([0.45, 16.0, 2.8]);
    }
}

// ============================================================================
// PART 2: TRAVEL LID (TOP PROTECTIVE COVER WITH LETTERING)
// ============================================================================
module p6_lid_shell() {
    difference() {
        rounded_box(lid_out_w, lid_out_d, lid_out_h, corner_r + lid_wall);
        translate([lid_wall, lid_wall, -1])
            rounded_box(lid_in_w, lid_in_d, lid_in_h + 1, corner_r + lid_tol);
    }
}

module p6_lid() {
    if (lid_text_mode == "emboss") {
        union() {
            p6_lid_shell();
            translate([lid_out_w / 2, lid_out_d / 2, lid_out_h - 0.05])
                linear_extrude(height = lid_text_depth + 0.05)
                    text(lid_text, size = lid_text_size, font = lid_font,
                         halign = "center", valign = "center");
        }
    } else if (lid_text_mode == "badge") {
        difference() {
            p6_lid_shell();
            // Recessed backing plate so big letters sit framed below the outer rim
            translate([lid_out_w * 0.16, lid_out_d * 0.18, lid_out_h - lid_text_depth])
                cube([lid_out_w * 0.68, lid_out_d * 0.64, lid_text_depth + 0.2]);
        }
        // Raised letters inside the recessed pocket
        translate([lid_out_w / 2, lid_out_d / 2, lid_out_h - lid_text_depth - 0.05])
            linear_extrude(height = lid_text_depth + 0.05)
                text(lid_text, size = lid_text_size, font = lid_font,
                     halign = "center", valign = "center");
    } else {
        // Pure inset / debossed lettering
        difference() {
            p6_lid_shell();
            translate([lid_out_w / 2, lid_out_d / 2, lid_out_h - lid_text_depth])
                linear_extrude(height = lid_text_depth + 0.2)
                    text(lid_text, size = lid_text_size, font = lid_font,
                         halign = "center", valign = "center");
        }
    }
}

// ============================================================================
// RENDER LAYOUT (Side-by-side on build plate)
// ============================================================================
p6_tray();

translate([tray_out_w + 12.0, 0, 0])
    p6_lid();
