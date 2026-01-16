每次生成代码后，要运行openscad保证没有语法错误。windows环境下，openscad的路径是"C:\Program
  Files\OpenSCAD\openscad.exe"。不能忽略WARNING，能够生成stl不代表代码正确，要保证编译没有WARNING的同时可以生成stl。


my目录下是一个升降桌的模型，请读完这个目录下的所有文件，然后帮我生成如下的装配视图：
1. leg0代表桌腿的下半部分，有四个桌腿，模块leg0_top_left生成两个，模块leg0_down_left生成两个。
两个leg0_top_left摆在左上/右下角；两个leg0_down_left摆在左下/右上角。
2. 左上与左下/右上与右下的桌腿之间插入的是模块rod_short，这样就明确了桌腿短边的距离。
3. 左上与右上/左下与右下的桌腿之间插入的是模块rod_long，这样就明确了桌腿长边的距离。
4. 在四个leg0上都放置模块leg1_bottom，所以模块leg1_bottom要生成四份。
5. 在四个leg1_bottom上放置模块leg1_top，模块leg1_top也是生成四份。

耦合关系：
1. rod_long_joiner正好插入两个rod_long挖空的部分。
2. screw_with_head顶部的正方体正好插入gear1挖空的部分
3. knob侧部的正方体正好插入gear2挖空的部分
4. shaft的两头，两个正方体正好插入gear2/gear1挖空的部分
5. rod_short/rod_long正好插入leg0的对应的挖空部分。
6. leg1_bottom/leg1_top的突出部和挖空部正好耦合。
当然，为了3d打印的配合公差，所有挖空的部分要把插入的部分大一些。

补充：
1. rod_short 模块的默认方向是沿 x 轴的长方体，但短边连接杆需要沿 y 轴方向（连接左上↔左下，右上↔右下）。
2. 修改两个长边的装配，从一个rod_long变更为两个rod_long加一个rod_long_joiner。注意，其中一个rod_long要翻转，两个rod_long是相对的，而rod_long_joiner在中间。只所以两个rod_long加一个rod_long_joiner构成长边，是因为我的3d打印机只能打印最长25cm的物体。而长边超过了这个长度，所以一分为二，中间加rod_long_joiner。而且不要把长边的朝向弄错了，它就是沿x轴的，不是向短边那样沿y轴的。一个从left到right，一个从right到left。整个长边装配好后，rod_long_joiner应该正好在中间，其中心处的x坐标应该为0
3. 现在把模块screw_with_head的顶部安装一个gear1模块，然后把它们插入模块leg1_bottom底部的洞中。一共有四个腿，都要这么做
  。screw_with_head由于小于洞的直径，会完全穿过。gear1大于洞的直径，所以会扣在leg1_bottom的底壁上。