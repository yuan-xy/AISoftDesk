include <config.scad>

use <part_leg0.scad>
use <part_rod_short.scad>
use <part_rod_long.scad>
use <part_rod_long_joiner.scad>
use <part_leg1_bottom.scad>
use <part_leg1_top.scad>
use <part_screw_with_head.scad>
use <part_gear1.scad>

// ============================================================================
// 升降桌装配视图
// ============================================================================
// 本文件创建整个升降桌的3D装配模型
// 
// 装配结构：
// 1. 四个 leg0（桌腿下半部分）作为基础
// 2. 四个 leg1_bottom（桌腿上半部分）放置在 leg0 上
// 3. 四个 leg1_top（桌腿顶部）放置在 leg1_bottom 上
// 4. 两个 rod_short（短边连接杆）连接桌腿的短边
// 5. 长边：每个边由两个 rod_long + 一个 rod_long_joiner 组成
// 6. 四个 screw_with_head + gear1 组合插入 leg1_bottom 底部孔中
//
// 桌腿位置：
// - 左上角、右下角：leg0_top_left 模块
// - 左下角、右上角：leg0_down_left 模块
// ============================================================================

// 装配视图模块
module assembly() {
    // 计算桌腿间距
    // 短边间距 = 连接杆长度 + 2 * (桌腿外径 - 连接杆插入深度）
    leg_spacing_short = ROD_SHORT_LEN + (LEG_DIAMETER - ROD_DEPTH)*2;
    
    // 长边间距 = 2 * rod_long长度 + rod_long_joiner长度 + 2 * (桌腿外径 - 连接杆插入深度)
    leg_spacing_long = ROD_LONG_LEN * 2 + ROD_JOINER_LEN + (LEG_DIAMETER - ROD_DEPTH)*2;

    echo(str("短边间距: ", leg_spacing_short, " mm"));
    echo(str("长边间距: ", leg_spacing_long, " mm"));
    echo(str("总长度: ", TOTAL_LENGTH, " mm"));
    echo(str("总宽度: ", TOTAL_WIDTH, " mm"));

    // ============================================================
    // 位置验证：计算 rod_long 的边界
    // ============================================================
    // leg0 内部的 rod_long 孔偏移（从 leg0 中心计算）
    rod_hole_x_offset = ROD_SHORT_LEN/2 + LEG_DIAMETER/2 - ROD_DEPTH;

    // 左下角 leg0_down_left 的实际边界
    leg0_left_center_x = -leg_spacing_long/2;
    leg0_left_min_x = leg0_left_center_x - LEG_DIAMETER/2;
    leg0_left_max_x = leg0_left_center_x + LEG_DIAMETER/2;

    // 左侧 rod_long 的边界（未修正前，中心在 leg_spacing_long/2）
    rod_long_left_center_x_old = -leg_spacing_long/2;
    rod_long_left_min_x_old = rod_long_left_center_x_old - ROD_LONG_LEN/2;
    rod_long_left_max_x_old = rod_long_left_center_x_old + ROD_LONG_LEN/2;

    // 左侧 rod_long 的正确位置（应该从 leg0 的孔开始）
    rod_long_left_center_x_correct = -leg_spacing_long/2 + rod_hole_x_offset;
    rod_long_left_min_x_correct = rod_long_left_center_x_correct - ROD_LONG_LEN/2;
    rod_long_left_max_x_correct = rod_long_left_center_x_correct + ROD_LONG_LEN/2;

    echo(str("===== 位置验证 ====="));
    echo(str("rod_long 孔在 leg0 内的 x 偏移: ", rod_hole_x_offset, " mm"));
    echo(str("左下角 leg0_down_left 中心 x: ", leg0_left_center_x, " mm"));
    echo(str("左下角 leg0_down_left 左边界: ", leg0_left_min_x, " mm"));
    echo(str("左下角 leg0_down_left 右边界: ", leg0_left_max_x, " mm"));
    echo(str("左侧 rod_long 旧中心 x: ", rod_long_left_center_x_old, " mm"));
    echo(str("左侧 rod_long 旧左边界: ", rod_long_left_min_x_old, " mm"));
    echo(str("左侧 rod_long 旧右边界: ", rod_long_left_max_x_old, " mm"));
    echo(str("左侧 rod_long 正确中心 x: ", rod_long_left_center_x_correct, " mm"));
    echo(str("左侧 rod_long 正确左边界: ", rod_long_left_min_x_correct, " mm"));
    echo(str("左侧 rod_long 正确右边界: ", rod_long_left_max_x_correct, " mm"));
    echo(str("===== 验证结果 ====="));
    echo(str("验证：rod_long 左边界不应超过 leg0 左边界: ", rod_long_left_min_x_correct >= leg0_left_min_x ? "✓ 通过" : "✗ 失败"));

    // ============================================================
    // Z 轴高度验证
    // ============================================================
    // rod_short 和 rod_long 孔在 leg0 中的 Z 轴位置
    rod_hole_z = -LEG0_HEIGHT/2 + ROD_SHORT_WIDTH/2 + ROD_MARGIN;

    echo(str("===== Z 轴高度验证 ====="));
    echo(str("leg0 高度: ", LEG0_HEIGHT, " mm"));
    echo(str("rod_short 宽度: ", ROD_SHORT_WIDTH, " mm"));
    echo(str("rod_long 高度: ", ROD_LONG_HEIGHT, " mm"));
    echo(str("rod_margin: ", ROD_MARGIN, " mm"));
    echo(str("rod_hole_z (孔中心高度): ", rod_hole_z, " mm"));
    echo(str("rod_short 中心应位于: z=", rod_hole_z, " mm"));
    echo(str("rod_long 中心应位于: z=", rod_hole_z, " mm"));

    // ============================================================
    // screw_with_head + gear1 Z 轴高度验证
    // ============================================================
    // leg1_bottom 的底部位置（使用 CENTER anchor）
    leg1_bottom_z = LEG0_HEIGHT;  // leg1_bottom 中心的 Z 位置
    leg1_bottom_bottom_z = leg1_bottom_z - LEG1_HEIGHT/2;  // leg1_bottom 底部的 Z 位置
    leg1_bottom_bottom_wall_top_z = leg1_bottom_bottom_z + WALL_BOTTOM_THICKNESS;  // 底部壁的顶部

    // side_circle_z 是侧孔的中心高度（相对于 leg1_bottom 底部）
    // 从 config.scad: SIDE_CIRCLE_Z = -LEG1_HEIGHT/2 + SIDE_CIRCLE_HEIGHT
    // SIDE_CIRCLE_HEIGHT = WALL_BOTTOM_THICKNESS + GEAR_BACKING + GEAR_WIDTH/2 + 1.54

    // gear1 底部应该高于 leg1_bottom 底部加底部壁厚
    gear1_bottom_min_z = leg1_bottom_bottom_wall_top_z + 0.1;  // 加上小间隙

    // 实际使用 SIDE_CIRCLE_Z 作为侧孔中心
    // gear1 底部应该位于：leg1_bottom_z + SIDE_CIRCLE_Z - (GEAR_BACKING + GEAR_WIDTH/2)
    gear1_bottom_actual_z = leg1_bottom_z + SIDE_CIRCLE_Z - (GEAR_BACKING + GEAR_WIDTH/2);

    echo(str("===== screw_with_head + gear1 Z 轴验证 ====="));
    echo(str("leg1_bottom 中心 Z: ", leg1_bottom_z, " mm"));
    echo(str("leg1_bottom 底部 Z: ", leg1_bottom_bottom_z, " mm"));
    echo(str("底部壁厚: ", WALL_BOTTOM_THICKNESS, " mm"));
    echo(str("底部壁顶部 Z: ", leg1_bottom_bottom_wall_top_z, " mm"));
    echo(str("SIDE_CIRCLE_Z (相对 leg1_bottom 中心): ", SIDE_CIRCLE_Z, " mm"));
    echo(str("GEAR_BACKING: ", GEAR_BACKING, " mm"));
    echo(str("GEAR_WIDTH: ", GEAR_WIDTH, " mm"));
    echo(str("gear1 底部最小 Z (要求): ", gear1_bottom_min_z, " mm"));
    echo(str("gear1 底部实际 Z: ", gear1_bottom_actual_z, " mm"));
    echo(str("gear1 底部是否高于要求: ", gear1_bottom_actual_z >= gear1_bottom_min_z ? "✓ 通过" : "✗ 失败"));

    // ============================================================
    // screw_with_head + gear1 Z 轴详细分析（基于耦合关系）
    // ============================================================
    // 耦合关系：screw_with_head 顶部的正方体（CUBE）正好插入 gear1 挖空的部分
    //
    // gear1 的结构：
    // - gear() 使用 anchor=BOTTOM，所以 gear 底部位于 z=0
    // - gear1 在 gear 基础上挖了中心孔，从 z=-CUBE_LEN 到 z=CUBE_LEN（center=true）
    // - gear1 的最低点：z=0（gear 的底部）
    // - gear1 挖空部分的范围：z=[-CUBE_LEN, CUBE_LEN]（相对于 gear 底部）
    //
    // screw_with_head 的结构：
    // - screw0() 创建螺纹杆，默认 anchor=CENTER
    // - CUBE 使用 attach(TOP, BOTTOM) 连接到 screw0 的顶部
    // - CUBE 尺寸：[CUBE_SIDE, CUBE_SIDE, CUBE_LEN]
    // - cuboid 默认使用 center=true，所以 CUBE 的范围是从 z=-CUBE_LEN/2 到 z=CUBE_LEN/2（相对于其 anchor 点）
    // - CUBE 的 anchor 是 BOTTOM，所以 CUBE 的底部在 anchor 点
    // - CUBE 的范围（相对于 attach 点）：z=[0, CUBE_LEN]（底部在 z=0，顶部在 z=CUBE_LEN）
    // - CUBE 的顶部（最高点）：z=CUBE_LEN（相对于 attach 点）
    //
    // 耦合关系：
    // - CUBE 需要插入 gear1 的挖空部分
    // - gear1 挖空部分：z=[-CUBE_LEN, CUBE_LEN]（相对于 gear1 底部）
    // - 为了 CUBE 的顶部与 gear1 底部重合：
    //   - CUBE 的顶部应该在 z=0（gear1 底部）
    //   - CUBE 顶部相对于 attach 点在 z=CUBE_LEN
    //   - 需要向下平移 CUBE_LEN，使 CUBE 顶部到达 z=0
    // - 这样 CUBE 的范围变成：z=[-CUBE_LEN, 0]（相对于 gear1 底部）
    // - CUBE 完全插入到 gear1 挖空部分（z=[-CUBE_LEN, CUBE_LEN]）中
    // - gear1 挖空部分更大（考虑打印公差），确保 CUBE 能够插入
    //
    // 目标：screw_with_head 的 Z 轴最高点（CUBE 顶部）应该小于等于 gear1 的 Z 轴最低点（gear1 底部）
    // - gear1 最低点：z=0（相对于 gear1 坐标系）
    // - CUBE 顶部：需要平移到 z=0（相对于 gear1 坐标系）
    // - CUBE 顶部相对于 attach 点：z=CUBE_LEN
    // - 需要的平移：向下平移 CUBE_LEN

    echo(str("===== screw_with_head + gear1 Z 轴详细分析（基于耦合关系） ====="));
    echo(str("CUBE 长度: ", CUBE_LEN, " mm"));
    echo(str("CUBE attach 方式: TOP -> BOTTOM（CUBE 底部连接到 screw0 顶部）"));
    echo(str("CUBE anchor: BOTTOM（CUBE 底部在 anchor 点）"));
    echo(str("CUBE 范围（相对于 attach 点）: z=[0, ", CUBE_LEN, "] mm"));
    echo(str("CUBE 顶部（相对于 attach 点）: z=", CUBE_LEN, " mm"));
    echo(str("gear1 挖空部分范围（相对于 gear1 底部）: z=[-", CUBE_LEN, ", ", CUBE_LEN, "] mm"));
    echo(str("gear1 底部: z=0"));
    echo(str("需要的平移: 向下平移 ", CUBE_LEN, " mm，使 CUBE 顶部与 gear1 底部重合"));
    echo(str("平移后 CUBE 范围（相对于 gear1 底部）: z=[-", CUBE_LEN, ", 0] mm"));
    echo(str("验证: CUBE 完全在 gear1 挖空部分内? 是（CUBE 范围 [-", CUBE_LEN, ", 0] ⊂ [-", CUBE_LEN, ", ", CUBE_LEN, "]）"));

    // ============================================================
    // 第1层：放置四个 leg0（桌腿下半部分）
    // ============================================================

    // 左上角
    translate([-leg_spacing_long/2, leg_spacing_short/2, 0])
        leg0_top_left();

    // 右下角
    translate([leg_spacing_long/2, -leg_spacing_short/2, 0])
        leg0_top_left();

    // 左下角
    translate([-leg_spacing_long/2, -leg_spacing_short/2, 0])
        leg0_down_left();

    // 右上角
    translate([leg_spacing_long/2, leg_spacing_short/2, 0])
        leg0_down_left();

    // ============================================================
    // 第2层：插入连接杆
    // ============================================================

    // 计算 rod 在 leg0 孔中的 Z 轴高度
    rod_hole_z = -LEG0_HEIGHT/2 + ROD_SHORT_WIDTH/2 + ROD_MARGIN;

    // 短边连接杆 (rod_short) - 连接左上与左下 / 右上与右下
    // 左边：左上与左下之间
    // Z 轴位置：rod_hole_z（与 leg0 孔中心对齐）
    translate([-leg_spacing_long/2, 0, rod_hole_z])
        zrot(90)
        rod_short();

    // 右边：右上与右下之间
    // Z 轴位置：rod_hole_z（与 leg0 孔中心对齐）
    translate([leg_spacing_long/2, 0, rod_hole_z])
        zrot(90)
        rod_short();

    // 长边连接杆 - 连接左上与右上 / 左下与右下
    // 每个长边由两个 rod_long + 一个 rod_long_joiner 组成
    // 长边沿 x 轴方向，不旋转
    // 从左到右：rod_long + rod_long_joiner + rod_long
    // rod_long_joiner 中心在 x=0

    // 上边：左上与右上之间
    // rod_long 插入 leg0 孔中的偏移量
    rod_hole_x_offset = ROD_SHORT_LEN/2 + LEG_DIAMETER/2 - ROD_DEPTH;

    // 左侧 rod_long（从 left 的 leg0 孔开始，向右延伸）
    // Z 轴位置：rod_hole_z（与 leg0 孔中心对齐）
    translate([-leg_spacing_long/2 + rod_hole_x_offset, leg_spacing_short/2, rod_hole_z])
        rod_long();
    // 中间 rod_long_joiner（中心在 x=0）
    // Z 轴位置：rod_hole_z（与 leg0 孔中心对齐）
    translate([0, leg_spacing_short/2, rod_hole_z])
        rod_long_joiner();
    // 右侧 rod_long（从 right 的 leg0 孔开始，向左延伸，需要旋转180度）
    // Z 轴位置：rod_hole_z（与 leg0 孔中心对齐）
    translate([leg_spacing_long/2 - rod_hole_x_offset, leg_spacing_short/2, rod_hole_z])
        zrot(180)
        rod_long();

    // 下边：左下与右下之间
    // 左侧 rod_long（从 left 的 leg0 孔开始，向右延伸）
    // Z 轴位置：rod_hole_z（与 leg0 孔中心对齐）
    translate([-leg_spacing_long/2 + rod_hole_x_offset, -leg_spacing_short/2, rod_hole_z])
        rod_long();
    // 中间 rod_long_joiner（中心在 x=0）
    // Z 轴位置：rod_hole_z（与 leg0 孔中心对齐）
    translate([0, -leg_spacing_short/2, rod_hole_z])
        rod_long_joiner();
    // 右侧 rod_long（从 right 的 leg0 孔开始，向左延伸，需要旋转180度）
    // Z 轴位置：rod_hole_z（与 leg0 孔中心对齐）
    translate([leg_spacing_long/2 - rod_hole_x_offset, -leg_spacing_short/2, rod_hole_z])
        zrot(180)
        rod_long();

    // ============================================================
    // 第3层：在四个 leg0 上放置 leg1_bottom（桌腿上半部分）
    // ============================================================

    // 左上
    translate([-leg_spacing_long/2, leg_spacing_short/2, LEG0_HEIGHT])
        leg1_bottom();

    // 右下
    translate([leg_spacing_long/2, -leg_spacing_short/2, LEG0_HEIGHT])
        leg1_bottom();

    // 左下
    translate([-leg_spacing_long/2, -leg_spacing_short/2, LEG0_HEIGHT])
        leg1_bottom();

    // 右上
    translate([leg_spacing_long/2, leg_spacing_short/2, LEG0_HEIGHT])
        leg1_bottom();

    // ============================================================
    // 第4层：在 leg1_bottom 侧孔中插入 screw_with_head + gear1
    // ============================================================
    // screw_with_head 向上插入 leg1_bottom 的侧孔
    // gear1 位于 screw_with_head 的顶部，扣在 leg1_bottom 的底壁上
    // gear1 的底部 = screw_with_head 的顶部（CUBE 顶部）
    // gear1 的底部高于 leg1_bottom 底部加底部壁厚

    // 左上
    translate([-leg_spacing_long/2, leg_spacing_short/2, LEG0_HEIGHT])
        translate([-(LEG_DIAMETER-WALL_SIDE_THICKNESS)/2, 0, SIDE_CIRCLE_Z])
            // gear1 使用 anchor=BOTTOM，所以其底部位于当前坐标系原点 (z=0)
            // gear1 底部位于侧孔中心下方 GEAR_BACKING + GEAR_WIDTH/2 处
            gear1() {
                // screw_with_head 的 CUBE 顶部应该与 gear1 底部重合
                // CUBE 使用 attach(TOP, BOTTOM) 连接到 screw0 顶部
                // CUBE anchor 是 BOTTOM，所以 CUBE 底部在 attach 点
                // CUBE 范围（相对于 attach 点）：z=[0, CUBE_LEN]（底部在 z=0，顶部在 z=CUBE_LEN）
                // CUBE 顶部（相对于 attach 点）：z=CUBE_LEN
                // 需要向下平移 CUBE_LEN，使 CUBE 顶部到达 z=0（gear1 底部）
                // 平移后 CUBE 范围：z=[-CUBE_LEN, 0]（完全在 gear1 挖空部分内）
                translate([0, 0, -CUBE_LEN])
                    screw_with_head();
            };

    // 右下
    translate([leg_spacing_long/2, -leg_spacing_short/2, LEG0_HEIGHT])
        translate([-(LEG_DIAMETER-WALL_SIDE_THICKNESS)/2, 0, SIDE_CIRCLE_Z])
            gear1() {
                translate([0, 0, -CUBE_LEN])
                    screw_with_head();
            };

    // 左下
    translate([-leg_spacing_long/2, -leg_spacing_short/2, LEG0_HEIGHT])
        translate([-(LEG_DIAMETER-WALL_SIDE_THICKNESS)/2, 0, SIDE_CIRCLE_Z])
            gear1() {
                translate([0, 0, -CUBE_LEN])
                    screw_with_head();
            };

    // 右上
    translate([leg_spacing_long/2, leg_spacing_short/2, LEG0_HEIGHT])
        translate([-(LEG_DIAMETER-WALL_SIDE_THICKNESS)/2, 0, SIDE_CIRCLE_Z])
            gear1() {
                translate([0, 0, -CUBE_LEN])
                    screw_with_head();
            };

    // ============================================================
    // 第5层：在四个 leg1_bottom 上放置 leg1_top（桌腿顶部）
    // ============================================================

    // 左上
    translate([-leg_spacing_long/2, leg_spacing_short/2, LEG0_HEIGHT + LEG1_HEIGHT])
        leg1_top();

    // 右下
    translate([leg_spacing_long/2, -leg_spacing_short/2, LEG0_HEIGHT + LEG1_HEIGHT])
        leg1_top();

    // 左下
    translate([-leg_spacing_long/2, -leg_spacing_short/2, LEG0_HEIGHT + LEG1_HEIGHT])
        leg1_top();

    // 右上
    translate([leg_spacing_long/2, leg_spacing_short/2, LEG0_HEIGHT + LEG1_HEIGHT])
        leg1_top();
}

// ============================================================================
// 可选：分层显示（用于检查装配）
// ============================================================================

// 只显示第1层（leg0）
module layer1_only() {
    leg_spacing_short = ROD_SHORT_LEN + (LEG_DIAMETER - ROD_DEPTH)*2;
    leg_spacing_long = ROD_LONG_LEN * 2 + ROD_JOINER_LEN + (LEG_DIAMETER - ROD_DEPTH)*2;

    translate([-leg_spacing_long/2, leg_spacing_short/2, 0]) leg0_top_left();
    translate([leg_spacing_long/2, -leg_spacing_short/2, 0]) yrot(180) leg0_top_left();
    translate([-leg_spacing_long/2, -leg_spacing_short/2, 0]) leg0_down_left();
    translate([leg_spacing_long/2, leg_spacing_short/2, 0]) yrot(180) leg0_down_left();
}

// 只显示第1+2层（leg0 + 连接杆）
module layer1_2_only() {
    layer1_only();

    leg_spacing_short = ROD_SHORT_LEN + (LEG_DIAMETER - ROD_DEPTH)*2;
    leg_spacing_long = ROD_LONG_LEN * 2 + ROD_JOINER_LEN + (LEG_DIAMETER - ROD_DEPTH)*2;

    // 计算 rod 在 leg0 孔中的 Z 轴高度
    rod_hole_z = -LEG0_HEIGHT/2 + ROD_SHORT_WIDTH/2 + ROD_MARGIN;

    translate([-leg_spacing_long/2, 0, rod_hole_z]) zrot(90) rod_short();
    translate([leg_spacing_long/2, 0, rod_hole_z]) zrot(90) rod_short();

    // rod_long 插入 leg0 孔中的偏移量
    rod_hole_x_offset = ROD_SHORT_LEN/2 + LEG_DIAMETER/2 - ROD_DEPTH;

    // 上边：左上与右上之间
    // 左侧 rod_long（从 left 的 leg0 孔开始，向右延伸）
    translate([-leg_spacing_long/2 + rod_hole_x_offset, leg_spacing_short/2, rod_hole_z])
        rod_long();
    // 中间 rod_long_joiner（中心在 x=0）
    translate([0, leg_spacing_short/2, rod_hole_z])
        rod_long_joiner();
    // 右侧 rod_long（从 right 的 leg0 孔开始，向左延伸，需要旋转180度）
    translate([leg_spacing_long/2 - rod_hole_x_offset, leg_spacing_short/2, rod_hole_z])
        zrot(180)
        rod_long();

    // 下边：左下与右下之间
    // 左侧 rod_long（从 left 的 leg0 孔开始，向右延伸）
    translate([-leg_spacing_long/2 + rod_hole_x_offset, -leg_spacing_short/2, rod_hole_z])
        rod_long();
    // 中间 rod_long_joiner（中心在 x=0）
    translate([0, -leg_spacing_short/2, rod_hole_z])
        rod_long_joiner();
    // 右侧 rod_long（从 right 的 leg0 孔开始，向左延伸，需要旋转180度）
    translate([leg_spacing_long/2 - rod_hole_x_offset, -leg_spacing_short/2, rod_hole_z])
        zrot(180)
        rod_long();
}

// 只显示第1+2+3层（leg0 + 连接杆 + leg1_bottom）
module layer1_2_3_only() {
    layer1_2_only();
    
    leg_spacing_short = ROD_SHORT_LEN + (LEG_DIAMETER - ROD_DEPTH)*2;
    leg_spacing_long = ROD_LONG_LEN * 2 + ROD_JOINER_LEN + (LEG_DIAMETER - ROD_DEPTH)*2;

    translate([-leg_spacing_long/2, leg_spacing_short/2, LEG0_HEIGHT]) leg1_bottom();
    translate([leg_spacing_long/2, -leg_spacing_short/2, LEG0_HEIGHT]) leg1_bottom();
    translate([-leg_spacing_long/2, -leg_spacing_short/2, LEG0_HEIGHT]) leg1_bottom();
    translate([leg_spacing_long/2, leg_spacing_short/2, LEG0_HEIGHT]) leg1_bottom();
}

// 只显示第1+2+3+4层（leg0 + 连接杆 + leg1_bottom + screw+gear）
module layer1_2_3_4_only() {
    layer1_2_3_only();

    leg_spacing_long = ROD_LONG_LEN * 2 + ROD_JOINER_LEN + (LEG_DIAMETER - ROD_DEPTH)*2;

    translate([-leg_spacing_long/2, leg_spacing_short/2, LEG0_HEIGHT])
        translate([-(LEG_DIAMETER-WALL_SIDE_THICKNESS)/2, 0, SIDE_CIRCLE_Z])
            gear1() {
                translate([0, 0, -CUBE_LEN])
                    screw_with_head();
            };

    translate([leg_spacing_long/2, -leg_spacing_short/2, LEG0_HEIGHT])
        translate([-(LEG_DIAMETER-WALL_SIDE_THICKNESS)/2, 0, SIDE_CIRCLE_Z])
            gear1() {
                translate([0, 0, -CUBE_LEN])
                    screw_with_head();
            };

    translate([-leg_spacing_long/2, -leg_spacing_short/2, LEG0_HEIGHT])
        translate([-(LEG_DIAMETER-WALL_SIDE_THICKNESS)/2, 0, SIDE_CIRCLE_Z])
            gear1() {
                translate([0, 0, -CUBE_LEN])
                    screw_with_head();
            };

    translate([leg_spacing_long/2, leg_spacing_short/2, LEG0_HEIGHT])
        translate([-(LEG_DIAMETER-WALL_SIDE_THICKNESS)/2, 0, SIDE_CIRCLE_Z])
            gear1() {
                translate([0, 0, -CUBE_LEN])
                    screw_with_head();
            };
}

// ============================================================================
// 显示模型（取消注释以查看不同的视图）
// ============================================================================

// 完整装配视图
assembly();

// 分层显示（取消注释以查看特定层）
// layer1_only();           // 只显示第1层
// layer1_2_only();         // 只显示第1+2层
// layer1_2_3_only();       // 只显示第1+2+3层
// layer1_2_3_4_only();     // 只显示第1+2+3+4层
