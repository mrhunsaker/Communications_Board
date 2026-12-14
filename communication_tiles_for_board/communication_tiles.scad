//
// Communication Tiles - OpenSCAD Customizer
// Keep this .scad file in the same folder as the 14 SVG files,
// or change svg_folder below to the folder containing them.
//

/* [Tile Selection] */
tile = "Drink"; // [Drink, Snack, Fidget, Bathroom, Hugs, Quiet, Tablet, Outside, Play, All_Done, More, Go_Home, Help, Break]

/* [Base] */
show_base = true;
base_width = 90;
base_depth = 90;
base_thickness = 1;

/* [Raised Artwork] */
artwork_height = 1.5;
artwork_color = "black";

/* [Positioning] */
center_artwork = true;
artwork_size = 88.9; // SVG physical size in mm
base_color = "white";

/* [File Location] */
// Leave as "." when the SVG files are beside this SCAD file.
// Example Windows path: "C:/Users/YourName/Downloads/communication_tiles_SVG"
svg_folder = ".";


// ---------- SVG file modules ----------

module raised_svg(filename) {
    color(artwork_color)
        translate([
            center_artwork ? (base_width - artwork_size) / 2 : 0,
            center_artwork ? (base_depth - artwork_size) / 2 : 0,
            show_base ? base_thickness : 0
        ])
            linear_extrude(height = artwork_height)
                import(str(svg_folder, "/", filename), center = false);
}

module tile_drink()    { raised_svg("05_Drink.svg"); }
module tile_snack()    { raised_svg("04_Snack.svg"); }
module tile_fidget()   { raised_svg("03_Fidget.svg"); }
module tile_bathroom() { raised_svg("02_Bathroom.svg"); }
module tile_hugs()     { raised_svg("01_Hugs.svg"); }
module tile_quiet()    { raised_svg("14_Quiet.svg"); }
module tile_tablet()   { raised_svg("13_Tablet.svg"); }
module tile_outside()  { raised_svg("12_Outside.svg"); }
module tile_play()     { raised_svg("11_Play.svg"); }
module tile_all_done() { raised_svg("10_All_Done.svg"); }
module tile_more()     { raised_svg("09_More.svg"); }
module tile_go_home()  { raised_svg("08_Go_Home.svg"); }
module tile_help()     { raised_svg("07_Help.svg"); }
module tile_break()    { raised_svg("06_Break.svg"); }


// ---------- Base module ----------

module plinth() {
    color(base_color)
        cube([base_width, base_depth, base_thickness]);
}


// ---------- Selected tile ----------

module selected_tile() {
    if (tile == "Drink")          tile_drink();
    else if (tile == "Snack")     tile_snack();
    else if (tile == "Fidget")    tile_fidget();
    else if (tile == "Bathroom")  tile_bathroom();
    else if (tile == "Hugs")      tile_hugs();
    else if (tile == "Quiet")     tile_quiet();
    else if (tile == "Tablet")    tile_tablet();
    else if (tile == "Outside")   tile_outside();
    else if (tile == "Play")      tile_play();
    else if (tile == "All_Done")  tile_all_done();
    else if (tile == "More")      tile_more();
    else if (tile == "Go_Home")   tile_go_home();
    else if (tile == "Help")      tile_help();
    else if (tile == "Break")     tile_break();
}


// ---------- Build ----------

if (show_base)
    plinth();

selected_tile();