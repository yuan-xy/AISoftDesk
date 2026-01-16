# 升降桌装配视图使用说明

## 文件说明
- `assembly.scad` - 完整的升降桌 3D 装配模型
- 可以在 OpenSCAD 中打开此文件查看完整装配

## 模型结构

### 装配层次
1. **第1层：四个 leg0（桌腿下半部分）**
   - 左上角、右下角：`leg0_top_left` 模块
   - 左下角、右上角：`leg0_down_left` 模块

2. **第2层：连接杆**
   - 短边：两个 `rod_short`（左上↔左下，右上↔右下）
   - 长边：两个 `rod_long`（左上↔右上，左下↔右下）

3. **第3层：四个 leg1_bottom（桌腿上半部分）**
   - 分别放置在四个 leg0 之上

4. **第4层：四个 leg1_top（桌腿顶部）**
   - 分别放置在四个 leg1_bottom 之上

### 位置计算
- **短边间距**：`ROD_SHORT_LEN + 2 * (LEG_DIAMETER - ROD_DEPTH)`
- **长边间距**：`ROD_LONG_LEN + 2 * (LEG_DIAMETER - ROD_DEPTH)`
- **桌腿高度**：`LEG0_HEIGHT + LEG1_HEIGHT`

## 使用方法

### 方法1：查看完整装配
直接在 OpenSCAD 中打开 `assembly.scad`，默认显示完整装配视图。

### 方法2：分层查看（便于检查装配）
取消注释相应的行来查看特定层：

```openscad
// 只显示第1层（leg0）
layer1_only();

// 只显示第1+2层（leg0 + 连接杆）
layer1_2_only();

// 只显示第1+2+3层（leg0 + 连接杆 + leg1_bottom）
layer1_2_3_only();
```

### 方法3：导出 STL
使用命令行导出 STL 文件：
```bash
"C:\Program Files\OpenSCAD\openscad.exe" -o assembly.stl assembly.scad
```

## 注意事项
1. 确保 `config.scad` 中所有参数设置正确
2. 装配视图中的 echo 输出会显示计算出的间距信息

## 颜期输出
在 OpenSCAD 控制台中会显示：
```
ECHO: "短边间距: <数值> mm"
ECHO: "长边间距: <数值> mm"
ECHO: "总长度: <数值> mm"
ECHO: "总宽度: <数值> mm"
```
