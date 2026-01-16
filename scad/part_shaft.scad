include <config.scad>

// 传动杆
module shaft() {
    // 左端正方形长方体作为基础
    cuboid([CUBE_SIDE-0.1, CUBE_SIDE-0.1, CUBE_LEN], anchor=BOT+BACK+LEFT) {
        // 中间圆柱体附加到顶部
        attach(TOP, child=BOT)
            cylinder(d=SCREW_DIAMETER-0.1, h=SHAFT_LEN - 2*CUBE_LEN, $fn=64) {
                // 右端正方形长方体附加到圆柱体顶部
                attach(TOP, child=BOT)
                    cuboid([CUBE_SIDE-0.1, CUBE_SIDE-0.1, CUBE_LEN], anchor=BOT+BACK+LEFT);
            }
    }
}

// 显示模型
shaft();
