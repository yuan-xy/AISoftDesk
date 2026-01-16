include <config.scad>

    
module rod_short() {
    cuboid(
        [ROD_SHORT_LEN, ROD_SHORT_WIDTH, ROD_SHORT_WIDTH],
        rounding=1,
        edges=[
            TOP+FRONT,  // Z轴朝上的前长边
            TOP+BACK   // Z轴朝上的后长边
        ],
        anchor=CENTER
    );
    children();
}

rod_short();