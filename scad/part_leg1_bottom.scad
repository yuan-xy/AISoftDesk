include <config.scad>

use <module_cube_hollow_side_hole.scad>


module _leg1_bottom() {
    intersection() {
        //得到下半部分
        cube_hollow_side_hole2();
        translate([-100, -100, -LEG1_HEIGHT/2])
        cube([200, 200, SIDE_CIRCLE_HEIGHT]);
    }
}


module leg1_bottom() {
    difference(){
        union() {
            _leg1_bottom();
            //添加连接器
            color("LightBlue")
            zrot(90)
            translate([(LEG_DIAMETER-WALL_SIDE_THICKNESS)/2, 0, SIDE_CIRCLE_Z])
            up(JOINER_SIZE/2-0.1)
            cube([JOINER_SIZE,LEG_DIAMETER/2,JOINER_SIZE], center=true);
            
            translate([0, -LEG_DIAMETER/2+0.1, SIDE_CIRCLE_Z])
            xrot(90)
            knuckle_hinge(length=LEG_DIAMETER/2, segs=5, offset=2, arm_height=1);
            translate([0, LEG_DIAMETER/2-0.1, SIDE_CIRCLE_Z])
            zrot(180)
            xrot(90)
            knuckle_hinge(length=LEG_DIAMETER/2, segs=5, offset=2, arm_height=1);
        }
        color("LightGreen")
        zrot(-90)
        translate([(LEG_DIAMETER-WALL_SIDE_THICKNESS)/2, 0, SIDE_CIRCLE_Z])
        down(JOINER_SIZE/2)
        cube([JOINER_SIZE+JOINER_MARGIN,LEG_DIAMETER/2+JOINER_MARGIN,JOINER_SIZE+JOINER_MARGIN], center=true);
    }
}


leg1_bottom();
