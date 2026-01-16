include <config.scad>

//ROD_LONG_LEN=5.1;  //test only

module rod_long() {
    difference(){
        union(){
            color("LightBlue")
            cuboid(
                [ROD_LONG_LEN, ROD_LONG_WIDTH, ROD_LONG_HEIGHT],
                rounding=1,
                edges=[
                    TOP+FRONT,  // Z轴朝上的前长边
                    TOP+BACK   // Z轴朝上的后长边
                ],
                anchor=CENTER
            );
        }
        color("Blue")
        translate([ROD_LONG_LEN/2-ROD_JOINER_LEN/2, 0, 0])
        cube([ROD_JOINER_LEN+0.1,ROD_LONG_WIDTH/2+0.1,ROD_LONG_HEIGHT/2+0.1], center=true);
    }
    children();
}


rod_long();
