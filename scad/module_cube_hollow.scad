include <config.scad>

WASHER = 1;


module cube_hollow_0() {
    // 外部长方体尺寸
    outer_size = [LEG_DIAMETER, LEG_DIAMETER, LEG1_HEIGHT];

    // 内部空腔尺寸
    inner_size = [
        LEG_DIAMETER - 2 * WALL_SIDE_THICKNESS,
        LEG_DIAMETER - 2 * WALL_SIDE_THICKNESS,
        LEG1_HEIGHT - WALL_BOTTOM_THICKNESS - LEG1_WALL_TOP_THICKNESS - WASHER
    ];

    union(){
        difference() {
            // 挖空内部
            translate([0,0,0])
            cube(
                [outer_size.x, outer_size.y, outer_size.z],
                center=true
            );

            down((LEG1_WALL_TOP_THICKNESS-WALL_BOTTOM_THICKNESS-WASHER)/2)
            cube(
                inner_size,
                center=true
            );

            // 底部居中的洞（圆柱体孔）
            // translate([0, 0, -LEG1_HEIGHT/2-0.1])
            // color("Cyan")
            // cylinder(
            //     d=BEARING_OUTER+0.1,
            //     h=BEARING_WIDTH,
            //     $fn=CYLINDER_SEGMENTS
            // );
            translate([0, 0, -LEG1_HEIGHT/2-0.01])
            color("Blue")
            cylinder(
                d=BEARING_INNER+0.2,
                h=BEARING_WIDTH+WASHER+0.1,
                $fn=CYLINDER_SEGMENTS
            );
        }
    }
    children();
}


module cube_hollow() {
    // 倒角半径参数
    chamfer_radius = 1;  // 倒角半径 [mm]

    difference() {
        cube_hollow_0();

        // 在顶部添加带倒角的孔
        translate([0, 0, LEG1_HEIGHT/2 - LEG1_TOP_HOLE_DEPTH])
        union() {
            // 主圆柱体
            color("Red")
            cylinder(
                d1=BEARING_INNER,
                d2=BEARING_INNER+1,
                h=LEG1_TOP_HOLE_DEPTH,
                $fn=CYLINDER_SEGMENTS
            );

            // 添加倒角圆锥，用于安装蘑菇头吸盘（在顶部边缘）
            color("Blue")
            translate([0, 0, LEG1_TOP_HOLE_DEPTH+0.1])
            mirror([0, 0, 1])
            cylinder(
                d1=LEG_DIAMETER-5,
                d2=(BEARING_INNER+0.1),
                h=3,
                $fn=CYLINDER_SEGMENTS
            );
        }
    }
}


cube_hollow();
