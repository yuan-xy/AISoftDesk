include <config.scad>

use <module_cube_hollow.scad>

// 创建带侧孔的抽壳长方体

module zhizheng(){
    difference() {
        difference() {
            // 外锥形支撑：从BEARING_OUTER直径逐渐缩小到BEARING_INNER直径
            color("Orange")
            cylinder(
                d1=LEG_DIAMETER-3,
                d2=BEARING_INNER,
                h=(BEARING_OUTER - BEARING_INNER),
                $fn=64
            );
            // 切掉外半部分（远离墙面的那一半）
            color("Yellow")
            translate([-100, -100, (BEARING_OUTER - BEARING_INNER) / 3])
            color("Red")
            cube([200, 200, (BEARING_OUTER - BEARING_INNER)], center=false);
        }
        // 中心孔（直径BEARING_INNER）
        translate([0, 0, -0.01])
        cylinder(
            d=BEARING_INNER,
            h=(BEARING_OUTER - BEARING_INNER) / 2 + 0.2,
            $fn=64
        );
    }
}

module cube_hollow_side_hole() {
    difference() {
        cube_hollow();
        // 侧壁的圆孔
        translate([-LEG_DIAMETER/2-0.01, 0, SIDE_CIRCLE_Z])
        rotate([0, 90, 0])
        color("LightBlue")
        cylinder(
            d=BEARING_OUTER,
            h=WALL_SIDE_THICKNESS + 0.02,
            $fn=64
        );
    }

    // 在右侧壁外添加环锥形支撑
    translate([LEG_DIAMETER/2, 0, SIDE_CIRCLE_Z])
    rotate([0, 90, 0])
    zhizheng();

    children();
}

module cube_hollow_side_hole2() {
    difference() {
        cube_hollow_side_hole();
        translate([LEG_DIAMETER/2+0.01, 0, SIDE_CIRCLE_Z])
        rotate([-90, 0, 90])
        color("Red")
        cylinder(
            d=BEARING_OUTER,
            h=WALL_SIDE_THICKNESS + 0.02,
            $fn=64
        );
    }
    // 在右侧壁外添加环锥形支撑
    translate([-LEG_DIAMETER/2, 0, SIDE_CIRCLE_Z])
    rotate([0, -90, 0])
    zhizheng();
    
    children();
}

//cube_hollow_side_hole();
//left(LEG_DIAMETER+10)
cube_hollow_side_hole2();