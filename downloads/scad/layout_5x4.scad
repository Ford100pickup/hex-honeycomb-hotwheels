// Starter layout preview: 5 columns x 4 car cells (20 cars) + controller + sensor cells,
// hanging from two French-cleat wall rails. The whole thing is rotated so +Y (up the wall)
// is +Z in OpenSCAD's viewer; the wall is the plane behind (+Y after rotation).
include <hex_lib.scad>
show_cars = true;
rotate([90,0,0]) {
  for (c=[0:layout_cols-1], r=[0:layout_rows-1]) translate(cell_pos(c,r)) {
    color("midnightblue") car_cell();
    if (show_cars) color(["red","gold","lime","deepskyblue","orange"][c])
        translate([0, floor_y(37), 37]) rotate([-floor_tilt,0,0]) translate([-37.5,0,-16]) cube([75,30,32]);
    if (r==layout_rows-1) color("gray") translate([0, hanger_y0, 0]) cleat_hanger();
  }
  translate(cell_pos(0,-1)) { color("dimgray") utility_cell("controller"); translate([0,0,D]) color("gray") hex_lid("controller"); }
  translate(cell_pos(2,-1)) { color("dimgray") utility_cell("sensor");     translate([0,0,D]) color("white") hex_lid("sensor"); }
  for (c=[0,1]) let(p = cell_pos(c, layout_rows-1)) color("tan")
    translate([-Ro, p[1] + hanger_y0 - (rail_h - cleat_t), -cleat_t]) cube([4*col_pitch + 2*Ro, rail_h, cleat_t]);
}
