include <config.scad>

// 齿轮模块

module gear(){
    difference() {
        color("lightblue")
        bevel_gear(
                mod = GEAR_MOD,
                teeth = GEAR_TEETH1,
                mate_teeth = GEAR_TEETH2,
                shaft_angle = GEAR_SHAFT_ANGLE,
                spiral = GEAR_SPIRAL,
                cutter_radius = GEAR_CUTTER_RADIUS,
                right_handed = false,
                face_width = GEAR_FACE_WIDTH,
                backing = GEAR_BACKING,
                anchor = BOTTOM,
                //anchor = "apex",
                orient = [0, 0, 1]
            );
    }
    children();
}

gear();