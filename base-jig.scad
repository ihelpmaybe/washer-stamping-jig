/*************************
 * Remix of Printables #719092
 * "Blockmit Cold Wallet Washer Stamping Jig Customizer" by muchtall
 * https://www.printables.com/model/719092-blockmit-cold-wallet-washer-stamping-jig-customize
 * Upstream: OpenSCAD customizer / Blockmit jig lineage.
 *************************/

/*************************
 * PARAMETERS
 *************************/
generate_base_stl        = "yes";
generate_plug_single_stl = "yes";
generate_plug_double_stl = "yes";

washer_diameter      = 32;
washer_hole_diameter = 8;
washer_thickness     = 2;

base_width  = 45;
base_length = 45;

indexer_depth     = 13;
spline_length     = 32;
spline_width      = 2.8;
cylinder_diameter = 36.5;

handle_length   = 8;
handle_diameter = 5;

tool_hole_width        = 6.5;
tool_hole_outer_offset = 4;

// Indexing
notch_count      = 20;
notch_step       = 360 / notch_count;
index_zero_angle = 0;

// Plug taper (MORE AGGRESSIVE TOP, SAME BOTTOM)
plug_bottom_d     = cylinder_diameter - 0.5;  // keep bottom the same
plug_top_extra_d  = 6.0;                      // more cone angle
fit_clearance_d   = 0.7;                      // slight bump helps sliding with bigger taper

// Plug height (TALLER)
plug_extra_height = 14;

// Double-hole spacing
double_hole_gap = 1.2;
double_hole_dx  = tool_hole_width + double_hole_gap;

// Rear plug keys
plug_key_count        = 2;   // TWO KEYS
plug_key_angle_offset = 0;

// Small practical clearances
key_fit_shave   = 0.7;
key_y_fudge     = 0.25;
key_top_clear_z = 0.25;

short_spline = cylinder_diameter;
total_depth  = washer_thickness + indexer_depth;

$fn = 128;

// BASE ONLY: widen the rim/mouth at the top of the cavity
base_mouth_flare_h       = 1.6;   // height of flared lead-in at top
base_mouth_flare_extra_d = 1.4;   // extra diameter at the very top edge


/*************************
 * DERIVED / HELPERS
 *************************/

tool_hole_y = -(
    (tool_hole_width/2 - washer_hole_diameter/2
     - (washer_diameter - washer_hole_diameter)/4)
);

// Notch cutter (rectangular), starts at washer_thickness and goes down indexer_depth
module spline_cut(angle_deg, len) {
    rotate([0,0,angle_deg])
        translate([-(spline_width/2), -(spline_length/2), washer_thickness])
            cube([spline_width, len, indexer_depth]);
}

// Washer pocket + tapered index cavity (MATCHES plug cone)
// + NEW: short flared mouth at the TOP of the cavity (base only)
module base_circular_cutters() {
    // washer recess
    cylinder(washer_thickness, d=washer_diameter);

    // main tapered cavity (fit)
    translate([0,0,washer_thickness])
        cylinder(
            h = indexer_depth,
            d1 = plug_bottom_d + fit_clearance_d,
            d2 = (plug_bottom_d + plug_top_extra_d) + fit_clearance_d
        );

    // NEW: widen the cavity "brim" at the very top for easier insertion/removal
    // This ONLY affects the top edge and reduces key/brim rubbing.
    // It does NOT change bottom diameter or plug geometry.
    translate([0,0,washer_thickness + indexer_depth - base_mouth_flare_h])
        cylinder(
            h  = base_mouth_flare_h,
            d1 = (plug_bottom_d + plug_top_extra_d) + fit_clearance_d,
            d2 = (plug_bottom_d + plug_top_extra_d) + fit_clearance_d + base_mouth_flare_extra_d
        );
}

// 20-position indexed ring
module indexed_spline_ring() {
    for (i = [0:notch_count-1])
        spline_cut(i * notch_step, short_spline);
}


/*************************
 * PLUG REAR KEYS (UNCHANGED)
 *************************/
module plug_key_spline() {
    key_z0      = washer_thickness;
    key_h       = indexer_depth - key_top_clear_z;
    key_w       = spline_width - key_fit_shave;

    for (k = [0 : plug_key_count - 1]) {
        rotate([0,0, plug_key_angle_offset + k * (360 / plug_key_count)])
            rotate([0,0,180])
                translate([-(key_w/2),
                           -(spline_length/2)+0.2 + key_y_fudge,
                           key_z0])
                    cube([key_w,
                          short_spline,
                          key_h]);
    }
}


/*************************
 * TOOL HOLES
 *************************/
module tool_hole_cut_at_xy(x, y) {
    translate([x-(tool_hole_width/2), y, 0])
        cube([tool_hole_width,
              tool_hole_width,
              indexer_depth + handle_length + plug_extra_height]);
}

module tool_hole_cut_inner() {
    tool_hole_cut_at_xy(0, tool_hole_y);
}

module tool_hole_cut_outer() {
    tool_hole_cut_at_xy(0, (-tool_hole_y) - tool_hole_outer_offset - 5.0);
}

module tool_hole_cut_inner_double_horizontal() {
    tool_hole_cut_at_xy(-double_hole_dx/2, tool_hole_y);
    tool_hole_cut_at_xy( double_hole_dx/2, tool_hole_y);
}


/*************************
 * PARTS
 *************************/
module base() {
    difference() {
        rotate([0,0,180])
            translate([-(base_width/2), -(base_width/2), 0])
                cube([base_width,
                      base_length,
                      washer_thickness + indexer_depth]);

        rotate([0,0,index_zero_angle]) {
            base_circular_cutters();
            indexed_spline_ring();
        }
    }
}

// Plug body (tapered cone, taller) — UNCHANGED
module plug_body_cone() {
    cylinder(
        h  = indexer_depth + plug_extra_height,
        d1 = plug_bottom_d,
        d2 = plug_bottom_d + plug_top_extra_d
    );
}

// Single plug — UNCHANGED
module indexer_plug_single() {
    difference() {
        rotate([0,0,index_zero_angle]) {
            plug_key_spline();
            plug_body_cone();

            cylinder(indexer_depth + plug_extra_height + handle_length,
                     d=handle_diameter);
        }

        rotate([0,0,index_zero_angle]) {
            tool_hole_cut_inner();
            tool_hole_cut_outer();
        }
    }
}

// Double plug — UNCHANGED
module indexer_plug_double_horizontal() {
    difference() {
        rotate([0,0,index_zero_angle]) {
            plug_key_spline();
            plug_body_cone();

            cylinder(indexer_depth + plug_extra_height + handle_length,
                     d=handle_diameter);
        }

        rotate([0,0,index_zero_angle]) {
            tool_hole_cut_inner_double_horizontal();
            tool_hole_cut_outer();
        }
    }
}


/*************************
 * BUILD
 *************************/
if (generate_plug_single_stl == "yes")
    translate([-55,0,0]) indexer_plug_single();

if (generate_plug_double_stl == "yes")
    translate([-10,0,0]) indexer_plug_double_horizontal();

if (generate_base_stl == "yes")
    translate([45,0,0]) base();
