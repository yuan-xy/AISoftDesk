include <config.scad>

use <module_gear.scad>

knob_height = 8;
knob_width = 30;

module knob() {
    cyl(d=knob_width, h=knob_height, texture="diamonds", tex_size=[3,3], style="min_edge", center=false);
    up(knob_height)
    hull(){
        cyl(d=knob_width/2, h=0.01, center=false);
        up(knob_height/2)
        cyl(d=SCREW_DIAMETER, h=knob_height/2, center=false);
    }
    up(knob_height*2)
    cyl(d=SCREW_DIAMETER, h=knob_height, center=false);

    up(knob_height*3+CUBE_LEN/2)
            // 右端正方形长方体
            //translate([-CUBE_SIDE/2, -CUBE_SIDE/2, SHAFT_LEN - CUBE_LEN])
                cube([CUBE_SIDE, CUBE_SIDE, CUBE_LEN], center=true);
}

knob();

