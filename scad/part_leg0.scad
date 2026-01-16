include <config.scad>



// 桌腿下部，一个带螺纹孔的长方体

EXTRA_LEN = 1.0;    // 螺纹孔公差
HOLE_SEGMENTS = 64;          // 螺纹孔渲染段数


HOLE_DEPTH = SCREW_LEN - WALL_BOTTOM_THICKNESS + EXTRA_LEN; // 螺纹孔深度 [mm]
HOLE_BEVEL = true;          // 是否在孔口添加倒角，便于插入


/*
function get_nearest_2_multiple(length) =
    assert(is_num(length) && length > 0, "length must be a positive number")
    length < 2 ? length :
    let(
        n = ceil(length / 2),
        result = length / n
    )
    result;


module gen_triangles(w,h, length){
    TRIANGLE_LEG = 1.414;   // 高。如果底边为2，斜角大概54.74°，大于45°，可以免支撑

    triangle_base = get_nearest_2_multiple(w);      // 等腰三角形底边长 [mm]
    num_triangles = ceil(w / 2);  // 锥体个数
    
    for (i = [0:num_triangles-1]) {
        color([i/num_triangles, 0, 0])
        zrot(90) ////三角形从xz平面 -> yz平面
        translate([
            -w/2+i*triangle_base,
            length/2,
            h/2        //移动到矩形顶部，用于无支撑打印
        ])
        xrot(90) //三角形从xy平面 -> xz平面
        linear_sweep(
            region = [
                [0, 0],                          // 底边左端点
                [triangle_base, 0],             // 底边右端点
                [triangle_base/2, TRIANGLE_LEG] // 顶点（等腰）
            ],
            h = length,
            anchor = FRONT+LEFT+BOTTOM
        );
    }
}
*/


module leg0(top_left) {
    xoffset0 = ROD_SHORT_LEN/2+LEG_DIAMETER/2-ROD_DEPTH;
    xoffset = top_left? xoffset0 : -xoffset0;
    
    difference() {
        // 长方体主体（底面为圆柱体底圆的外接正方形）
        color("Red", 0.8)
        translate([0,0,0])
        cuboid([LEG_DIAMETER, LEG_DIAMETER, LEG0_HEIGHT]);
        color("Blue")
        translate([0,0,LEG0_HEIGHT/2+0.1])
        // TODO： support USE_T8 = false;
        if (USE_T8) {
            trapezoidal_threaded_rod(
                d=SCREW_DIAMETER+EXTRA_LEN,
                l=HOLE_DEPTH,
                pitch=SCREW_PITCH,
                thread_angle=T8_THREAD_ANGLE,
                thread_depth=T8_THREAD_DEPTH,
                internal=true,          // 创建内螺纹掩码
                bevel=HOLE_BEVEL,
                $fn=HOLE_SEGMENTS,
                anchor=TOP
            );
        }else{
            //使用外径12内径8的螺母
            cylinder(d=12+0.2, h=HOLE_DEPTH, $fn=HOLE_SEGMENTS, anchor=TOP);
            //法兰盘上有三个M6螺纹孔
            for (angle = [0, 120, 240]) {
                rotate(angle)
                left(12)
                screw("M7", length=15, head="none", anchor=TOP);
            }
        }

        //
        color("Green")
        translate([
            xoffset,
            0,
            -LEG0_HEIGHT/2+ROD_SHORT_WIDTH/2+ROD_MARGIN
        ])
        cuboid(
                [ROD_SHORT_LEN, ROD_SHORT_WIDTH+0.1, ROD_SHORT_WIDTH+0.1],
                anchor=CENTER
            );
     
        color("LightGreen")
        zrot(90)
        translate([ROD_SHORT_LEN/2+LEG_DIAMETER/2-ROD_DEPTH,0,-LEG0_HEIGHT/2+ROD_SHORT_WIDTH/2+ROD_MARGIN])
        union(){
            cuboid(
                [ROD_SHORT_LEN, ROD_LONG_WIDTH+0.1, ROD_LONG_HEIGHT+0.1],
                anchor=CENTER
            );   
            //gen_triangles(ROD_LONG_WIDTH,ROD_LONG_HEIGHT,ROD_SHORT_LEN);
        }
    }
    children();
}

module leg0_top_left() { //top_left or down_right
   leg0(true);
}

module leg0_down_left() { //down_left or top_right
   leg0(false);
}

leg0_down_left();