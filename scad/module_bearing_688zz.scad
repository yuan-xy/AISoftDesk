include <config.scad>

// ============================================================================
// 创建688zz轴承模型（内径8mm，外径16mm，宽度5mm）
// ============================================================================

module bearing_688zz() {
    // 轴承参数
    inner_diameter = 8;   // 内径 [mm]
    outer_diameter = 16;  // 外径 [mm]
    width = 5;             // 宽度 [mm]

    // 创建轴承模型
    // 使用 linear_extrude 拉伸圆形外轮廓
    linear_extrude(height=width, convexity=10, $fn=64)
    circle(d=outer_diameter);
}

bearing_688zz();