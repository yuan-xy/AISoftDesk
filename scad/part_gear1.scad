include <config.scad>

use <module_gear.scad>


module gear1(){
    difference() {
        color("lightblue")
        gear();

        // 在齿轮中间挖一个边长为CUBE_SIDE的正方形孔
        // 深度为CUBE_LEN
        translate([0, 0, 0])
        cube(
            [CUBE_SIDE+0.1, CUBE_SIDE+0.1, CUBE_LEN*2],
            center=true
        );
    }
    children();
}


gear1();

// left(20)
// gear2();