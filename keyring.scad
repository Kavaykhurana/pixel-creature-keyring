// Pixel creature keyring • millimetres • XY front, +Y up, back on Z = 0
part = "all"; // [all,body,eyes]
$fn = 64;

torso_half_width = 15;
torso_bottom = 8.5;
torso_top = 31;
arm_half_span = 22.5;
arm_bottom = 14.5;
arm_top = 23.5;

foot_y = 0;
leg_width = 4.5;
leg_overlap = 0.5;
leg_top = torso_bottom + leg_overlap;
inner_leg_x = 3;
leg_x = [-torso_half_width, -inner_leg_x - leg_width,
         inner_leg_x, torso_half_width - leg_width];

loop_center = [0, 34];
loop_diameter = 10.5;
hole_diameter = 4.5;
outer_radius = 0.8;
inner_radius = 0.5;

back_z = 0;
body_top = 6.0;
step_height = 0.2;
chamfer = 0.6;
// Each neighbouring pair of planes bounds one slice. Both faces step inwards.
planes = [back_z, step_height, 2 * step_height, chamfer,
          body_top - chamfer, body_top - 2 * step_height,
          body_top - step_height, body_top];
insets = [chamfer, 2 * step_height, step_height, 0,
          step_height, 2 * step_height, chamfer];

eye_size = 4.2;
eye_outer_x = 11;
eye_x = [-eye_outer_x, eye_outer_x - eye_size];
eye_bottom = 22.8;
eye_top = 6.8;
fusion_overlap = 0.01;
eye_base = part == "all" ? body_top - fusion_overlap : body_top;

body_color = "#F2541B";
eye_color = "#111111";

module silhouette() {
    union() {
        translate([-torso_half_width, torso_bottom])
            square([2 * torso_half_width, torso_top - torso_bottom]);
        translate([-arm_half_span, arm_bottom])
            square([2 * arm_half_span, arm_top - arm_bottom]);
        for (x = leg_x)
            translate([x, foot_y]) square([leg_width, leg_top - foot_y]);
        translate(loop_center) circle(d = loop_diameter);
    }
}

module outline() {
    difference() {
        offset(r = outer_radius)
            offset(delta = -outer_radius)
                offset(r = -inner_radius)
                    offset(delta = inner_radius)
                        silhouette();
        translate(loop_center) circle(d = hole_diameter);
    }
}

module body() {
    color(body_color)
        union() {
            for (i = [0 : len(insets) - 1])
                translate([0, 0, planes[i]])
                    linear_extrude(height = planes[i+1] - planes[i])
                        if (insets[i] == 0) outline();
                        else offset(delta = -insets[i]) outline();
        }
}

module eyes() {
    color(eye_color)
        for (x = eye_x)
            translate([x, eye_bottom, eye_base])
                cube([eye_size, eye_size, eye_top - eye_base]);
}

assert(part == "all" || part == "body" || part == "eyes",
       str("Invalid part '", part, "'. Choose all, body or eyes."));
union() {
    if (part != "eyes") body();
    if (part != "body") eyes();
}
