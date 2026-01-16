include <config.scad>

use <part_gear1.scad>


module gear2(){
    rod_len = LEG_DIAMETER-WALL_SIDE_THICKNESS*2-CUBE_LEN;
    
    gear1();
    translate([0, 0, CUBE_LEN])
    difference(){
        union(){
            cylinder(d=SCREW_DIAMETER, h=rod_len-CUBE_LEN, $fn=64);
            up(rod_len-CUBE_LEN)
            cylinder(d=SCREW_DIAMETER+2, h=CUBE_LEN, $fn=64);
        }
        up(rod_len)
        cube(
            [CUBE_SIDE+0.1, CUBE_SIDE+0.1, CUBE_LEN*2],
            center=true
        );
    }
    children();
}


gear2();