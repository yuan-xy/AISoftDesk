include <config.scad>


module screw0(){
    if (USE_T8) {
        trapezoidal_threaded_rod(
            d=SCREW_DIAMETER-0.15,
            l=SCREW_LEN,
            pitch=SCREW_PITCH,
            thread_angle=T8_THREAD_ANGLE,
            thread_depth=T8_THREAD_DEPTH,
            $fn=SCREW_SEGMENTS
        )
        children();
    } else {
        if (false && SCREW_DIAMETER == 8) {
            screw("M8", head="none", length=SCREW_LEN)
            children();
        } else {
            threaded_rod(
                d=SCREW_DIAMETER-0.4,
                l=SCREW_LEN,
                pitch=1.25, //M8螺纹标准间距
                $fn=SCREW_SEGMENTS
            )
            children();
        }
    }
}

module screw_with_head() {
    screw0(){
            // 长方体（以attach方式相对定位到trapezoidal_threaded_rod的底部）
            // 底面为丝杆底圆的内接正方形
            attach(TOP, BOTTOM)
            cuboid(
                [CUBE_SIDE, CUBE_SIDE, CUBE_LEN],
                chamfer=0.1,           // 倒角大小 [mm]
                edges=[[0,0,1,1], [0,0,1,1], [0,0,1,1]]  // 只对顶面边缘倒角
            );
        }
    children();
}


screw_with_head();