include <config.scad>

module rod_long_joiner() {
    cuboid(
        [ROD_JOINER_LEN*2, ROD_LONG_WIDTH/2, ROD_LONG_HEIGHT/2],
        rounding=1,
        edges=[
            TOP+FRONT,  // Z轴朝上的前长边
            TOP+BACK   // Z轴朝上的后长边
        ],
        anchor=CENTER
    );
    children();
}


// rod_long();
// right(ROD_LONG_LEN/2+ROD_JOINER_LEN+1)
rod_long_joiner();
