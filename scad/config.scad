include <BOSL2/std.scad>
include <BOSL2/threading.scad>
include <BOSL2/gears.scad>
include <BOSL2/joiners.scad>
include <BOSL2/hinges.scad>
include <BOSL2/screws.scad>

// ============================================================================
// 轴承参数, MR148ZZ用于小尺寸验证，608ZZ用于最终尺寸
// ============================================================================
USE_608ZZ = true; // 608ZZ or MR148ZZ

BEARING_INNER = USE_608ZZ ? 8 : 8;
BEARING_OUTER = USE_608ZZ ? 22 : 14;
BEARING_WIDTH = USE_608ZZ ? 7 : 4;


// ============================================================================
// 丝杆尺寸参数
// ============================================================================
USE_T8 = true;      // 是否使用T8梯形螺纹（true = 梯形螺纹，false = 标准三角螺纹）

SCREW_DIAMETER = 8;        // 丝杆外径 [mm]
SCREW_LEN = USE_608ZZ ? 150 : 30;          // 丝杆总长度 [mm]
SCREW_PITCH = 2;           // 导程（螺纹间距）[mm]
T8_THREAD_ANGLE = 30;    // 螺纹角度（螺纹面之间的夹角）[度]
T8_THREAD_DEPTH = SCREW_PITCH/2;     // 螺纹深度 [mm]（默认 = pitch/2）
SCREW_SEGMENTS = 32;        // 渲染段数，数值越大越平滑

// 丝杆头长方体参数（连接件）
CUBE_LEN = 3.5;         // 长方体长度 [mm]
CUBE_SIDE = SCREW_DIAMETER * sqrt(2) / 2;  // 底面螺纹内接正方形边长



// ============================================================================
// 锥齿轮参数
// ============================================================================
GEAR_MOD = USE_608ZZ ? 1.3 : 1;       // 模数
GEAR_TEETH1 = 15;          // 第一个齿轮的齿数
GEAR_TEETH2 = 15;          // 第二个齿轮的齿数
GEAR_FACE_WIDTH = USE_608ZZ ? 7 : 6;       // 齿宽
GEAR_BACKING = 1;          // 背部厚度
GEAR_SPIRAL = 0;           // 螺旋角（0 表示直齿）
GEAR_CUTTER_RADIUS = 0;    // 刀盘半径（0 表示直齿）
GEAR_SHAFT_ANGLE = 90;     // 轴角（90 度）

GEAR_WIDTH = GEAR_MOD*GEAR_TEETH1;




// ============================================================================
// 桌腿尺寸参数
// ============================================================================
LEG0_HEIGHT = USE_608ZZ ? 220 : 40;       // 桌腿下段的高度
LEG1_HEIGHT = LEG0_HEIGHT+2;         // 桌腿上段的高度
LEG1_TOP_HOLE_DEPTH = 8;

//桌腿由两段打印件+中间的丝杆组成，所以桌腿的最低高度是LEG0_HEIGHT+LEG0_HEIGHT2

WALL_SIDE_THICKNESS = BEARING_WIDTH;    // 桌腿侧边壁厚
WALL_BOTTOM_THICKNESS = BEARING_WIDTH;  // 桌腿底部壁厚
LEG1_WALL_TOP_THICKNESS = LEG1_TOP_HOLE_DEPTH + 2; // 桌腿1顶部壁厚

LEG_DIAMETER = (GEAR_WIDTH + GEAR_BACKING*2 + 3.33) + BEARING_WIDTH*2;     // 桌腿外径

SIDE_CIRCLE_HEIGHT = WALL_BOTTOM_THICKNESS+GEAR_BACKING+GEAR_WIDTH/2 +1.54;
SIDE_CIRCLE_Z = -LEG1_HEIGHT/2 + SIDE_CIRCLE_HEIGHT;


// 桌腿连接参数
ROD_SHORT_WIDTH = 15;  //短连接杆宽度
ROD_SHORT_LEN = USE_608ZZ ? 220 : 80;  //连接杆长度


ROD_LONG_WIDTH = 18+1;  //长连接杆宽度. 18是经过测试joiner能生成stl的最低长度
ROD_LONG_HEIGHT = 15;  //长连接杆高度
ROD_LONG_LEN = USE_608ZZ ? 380/2 : 60;  //长连接杆长度
ROD_JOINER_LEN = 10/2;


ROD_MARGIN = USE_608ZZ ? 20 : 10; //连接杆离地高度
ROD_DEPTH = USE_608ZZ ? 10 : 7;   //连接杆插入深度

SHAFT_LEN = ROD_SHORT_LEN -ROD_DEPTH*2 + (BEARING_WIDTH+CUBE_LEN+0.1)*2;  // 传动杆总长度

JOINER_MARGIN = USE_608ZZ ? 0.15 : 0.1;
JOINER_SIZE = WALL_SIDE_THICKNESS/2;

//桌子的总体尺寸
TOTAL_LENGTH = ROD_LONG_LEN*2 + (LEG_DIAMETER-ROD_DEPTH)*2;
TOTAL_WIDTH = ROD_SHORT_LEN + (LEG_DIAMETER-ROD_DEPTH)*2;


// ============================================================================
// 公差设置
// ============================================================================
// 调整这些参数以控制丝杆与孔的配合间隙
// 默认：无额外间隙
$fa = 1;                    // 片段生成的最小角度 [度]
$fs = 0.5;                  // 片段的最小尺寸 [mm]
$slop = 0.1;                   // 内螺纹的额外间隙 [mm]

CYLINDER_SEGMENTS = 64;     // 圆柱体渲染段数
