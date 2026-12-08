// =====================================================================
//  Hot Wheels HEX HONEYCOMB wall display  -  parameters + geometry
//  Scott Mears / Bambu A1 (256 mm bed), 0.4 nozzle, textured PEI, PETG
//  One car per hex cell. Cells interlock on all 6 faces with sliding
//  dovetails that run front-to-back, so any cell can be pulled straight
//  out of the wall for re-arranging / expansion.
//  Coordinates (as printed AND as hung): X = horizontal, Y = up the wall,
//  Z = out of the wall (z = 0 is the back plate, which sits on the bed).
//  Dovetail rules: 15deg dovetail flank, 3 mm deep, 0.20 clr/side, 0.5 lead-in,
//  rail extruded in Z (prints standing, no supports); 2.4 mm structural walls,
//  1.6 covers; press -0.05 / slip +0.2; magnet +0.15.
// =====================================================================

/* [Cell] */
F          = 90;      // inner flat-to-flat (vertical), mm
wall       = 2.4;     // structural wall
D          = 60;      // cell depth incl. back plate (out from the wall)
back_t     = 2.4;     // back plate
face_gap   = 0.2;     // gap between neighbouring faces (rail is lengthened by this)

/* [Car floor] */
floor_tilt   = 12;    // deg, floor rises toward the front so the car leans back / shows its roof
floor_h_back = 24;    // floor top height above the inner bottom face, at the rear stop
floor_t      = 2.4;
gutter       = 12;    // wire gutter between back plate and rear stop (Z)
rear_lip     = 6;     // rear wheel stop height
front_lip    = 2;     // front lip height (was 3; 2 clears ~35 mm-tall cars)
lip_ramp     = 3.5*front_lip/3;   // front-lip ramp length along the floor (local); 2.33 at front_lip 2. Keeps the slope of the tested fix (front_lip 3, 3.5): ~35-37deg from horizontal as printed.
rib_x        = [-12, 14];   // gutter rib centres (X)
rib_t        = 1.6;   // gutter rib thickness


/* [Dovetail] */
dt_depth   = 3.0;
dt_neck    = 8;
dt_flank   = 15;
dt_clr     = 0.20;    // 0.15 = snug
dt_chamfer = 0.5;
dt_bump    = 0.2;     // printed detent bump on rail tip (0 = off; 0.29 if 0.2 clicks too loose)
dt_magnets = false;   // optional 3x1 magnet pockets instead of / with the bump
dt_mag_d   = 3; dt_mag_h = 1;
mag_clr    = 0.15;

/* [Wiring] */
win_w      = 10;      // pass-through window (along face)
win_h      = 11;      // window height (Z), sits in the rear gutter band
win_off    = 17;      // window offset from face centre (male +, female -)

/* [LED] */
led_sleeved = false;
led_w      = led_sleeved ? 12.6 : 10.6;
led_rib_h  = 6.5;     // ribs hanging from the ceiling form the channel
led_rib_t  = 1.6;
diff_t     = 0.8; diff_groove = 0.6;
leds_per_cell = 3;    // 3 x WS2812B @ 60/m = 50 mm

/* [Wall mount] */
cleat_t    = 10;      // French-cleat thickness = stand-off of the honeycomb from the wall
rail_h     = 30;      // wall rail height (<= 57.5 - hanger_h, see notes)
rail_len   = 240;     // printed segment length (A1 bed)
hanger_w   = 64;
hanger_y0  = -14;     // hanger span relative to cell centre (bevel tip at y0)
hanger_y1  = 8;
insert_x   = 20;      // M3 heat-set positions on every back plate
insert_y   = 0;

$fn = 40;
eps = 0.01;

// ------------------------------------------------ derived
Fo   = F + 2*wall;              // outer flat-to-flat (94.8)
P    = Fo + face_gap;           // grid pitch flat-to-flat (95.0)
Ri   = F/sqrt(3);  Ro = Fo/sqrt(3);  RP = P/sqrt(3);
col_pitch = 1.5*RP;
function cell_pos(c, r) = [c*col_pitch, r*P - (c%2)*P/2];
function face_ang(k) = 30 + 60*k;      // k 0..2 male (upper faces), 3..5 female
module hexagon(f) { circle(r=f/sqrt(3), $fn=6); }   // flat top & bottom

// ------------------------------------------------ dovetail
function dt_w1() = dt_neck/2 + dt_depth*tan(dt_flank);
module dt_profile(grow=0) {
    offset(delta=grow) polygon([[-1,-dt_neck/2],[0,-dt_neck/2],[dt_depth,-dt_w1()],
                                [dt_depth,dt_w1()],[0,dt_neck/2],[-1,dt_neck/2]]);
}
module dt_male2d() {   // starts at our face, bridges face_gap, then the true dovetail
    translate([-eps,-dt_neck/2]) square([face_gap+2*eps, dt_neck]);
    translate([face_gap,0]) intersection(){ dt_profile(0); translate([0,-20]) square([dt_depth,40]); }
}
module dt_rail(h) {
    c = dt_chamfer; L = face_gap+dt_depth;
    difference() {
        union() {
            hull() { translate([0,0,c]) linear_extrude(h-2*c) dt_male2d();
                     linear_extrude(h) offset(delta=-c) dt_male2d(); }
            if (dt_bump>0) translate([L-1.5+dt_bump,0,h-6]) sphere(r=1.5, $fn=24);
        }
        if (dt_magnets) translate([L-dt_mag_h-mag_clr+eps,0,h/2]) rotate([0,90,0]) cylinder(d=dt_mag_d+mag_clr, h=dt_mag_h+mag_clr);
    }
}
module dt_groove(h) {   // cutter, narrow at x=0, deepening toward +x
    c = dt_chamfer;
    translate([0,0,-1]) linear_extrude(h+2) dt_profile(dt_clr);
    hull() { translate([0,0,h-c-eps]) linear_extrude(2*c) dt_profile(dt_clr);
             translate([0,0,h]) linear_extrude(1) dt_profile(dt_clr+c); }
    if (dt_bump>0) translate([dt_depth+dt_clr+1.0,0,h-6]) sphere(r=1.5, $fn=24);   // dimple 0.5 deep
    if (dt_magnets) translate([dt_depth+dt_clr-eps,0,h/2]) rotate([0,90,0]) cylinder(d=dt_mag_d+mag_clr, h=dt_mag_h+mag_clr);
}
rib_depth = dt_depth + dt_clr + 2.6;                 // wall thickness behind a groove = 2.6
rib_w     = 2*(dt_w1()+dt_clr) + 2*2.4;

module on_face(k) { rotate([0,0,face_ang(k)]) translate([Fo/2,0,0]) children(); }

// ------------------------------------------------ shell with joints + windows
module hex_shell(depth=D, windows=true, back=true) {
    difference() {
        union() {
            linear_extrude(depth) difference() { hexagon(Fo); hexagon(F); }
            if (back) linear_extrude(back_t) hexagon(Fo);
            for (k=[3:5]) on_face(k) translate([-rib_depth, -rib_w/2, 0]) cube([rib_depth-wall+eps, rib_w, depth]);
            for (k=[0:2]) on_face(k) dt_rail(depth);
        }
        for (k=[3:5]) on_face(k) mirror([1,0,0]) dt_groove(depth);
        if (windows) for (k=[0:5]) on_face(k)
            translate([-wall-1, (k<3 ? win_off : -win_off) - win_w/2, back_t]) cube([wall+2, win_w, win_h]);
        // back edge relief against elephant foot
        translate([0,0,-eps]) linear_extrude(0.4) difference(){ hexagon(Fo+2); hexagon(Fo-0.8); }
    }
}

// M3 heat-set bosses on every back plate (for cleat hanger / stand-off)
module insert_bosses() { for (sx=[-1,1]) translate([sx*insert_x, insert_y, 0]) cylinder(d=8.5, h=back_t+5); }
module insert_holes()  { for (sx=[-1,1]) translate([sx*insert_x, insert_y, -1]) cylinder(d=4.0, h=1+back_t+4.5); }

// ------------------------------------------------ car cell
function floor_y(z) = -F/2 + floor_h_back + (z - (back_t+gutter))*tan(floor_tilt);   // floor TOP
module car_floor() {
    zs = back_t + gutter;
    intersection() {
        linear_extrude(D) hexagon(F+0.2);
        union() {
            // tilted plate
            translate([0, floor_y(zs), zs]) rotate([-floor_tilt,0,0]) translate([-60,-floor_t,0]) cube([120, floor_t, (D-zs)/cos(floor_tilt)+2]);
            // rear wheel stop
            translate([0, floor_y(zs), zs]) rotate([-floor_tilt,0,0]) translate([-60,-floor_t,0]) cube([120, floor_t+rear_lip, 2]);
            // front lip: car-side face is a ramp (ramp fix 2) so it is no longer a ~12deg-from-horizontal ledge bridging ~92 mm
            translate([0, floor_y(D), D]) rotate([-floor_tilt,0,0]) rotate([90,0,90]) translate([0,0,-60]) linear_extrude(120)
                polygon([[-floor_t, -2.2-lip_ramp], [0, -2.2-lip_ramp], [front_lip, -2.2], [front_lip, 0], [-floor_t, 0]]);   // local (y,z)
        }
    }
}
// gutter support ribs (rib fix 1): stand on the back plate inside the wire gutter, under the rear stop's underside.
// Splits the 70-78 mm rear-stop bridge into 20-26 mm spans; the gutter stays open between the ribs for wiring.
// NOTE: rib Y/Z section is fitted to the default floor (floor_h_back=24, floor_tilt=12, gutter=12, floor_t=2.4); re-fit if you change those.
module floor_ribs() {
    for (x = rib_x) translate([x - rib_t/2, 0, 0]) rotate([90,0,90]) linear_extrude(rib_t)
        polygon([[-23.35, back_t-0.1], [-15.13, back_t-0.1], [-15.13, 13.35], [-23.35, 15.10]]);   // (Y,Z)
}
module led_channel() {   // two ribs from the ceiling, diffuser slides in from the front
    difference() {
        for (sx=[-1,1]) translate([sx*(led_w/2+led_rib_t/2) - led_rib_t/2, F/2-led_rib_h, 3]) cube([led_rib_t, led_rib_h+eps, D-3.5]);
        for (sx=[-1,1]) translate([sx*(led_w/2) - (sx>0?0:diff_groove), F/2-led_rib_h+0.8, 2]) cube([diff_groove, diff_t+0.2, D]);
    }
}
module car_cell() {
    difference() {
        union() { hex_shell(); car_floor(); led_channel(); insert_bosses(); floor_ribs(); }
        insert_holes();
        // strip wire entry through the ceiling ribs' rear end is open (ribs start at z=3)
    }
}

// ------------------------------------------------ utility cells (controller / sensor)
lid_boss_ang = [0, 120, 240];
module utility_cell(type="controller") {
    difference() {
        union() {
            hex_shell(); insert_bosses();
            for (a=lid_boss_ang) hull() {
                rotate([0,0,a]) translate([Ri-6,0,back_t]) cylinder(d=7, h=D-back_t);
                rotate([0,0,a]) translate([Ri-1,0,back_t]) cylinder(d=2, h=D-back_t);
            }
            if (type=="controller")   // perfboard 50x70 stand-offs, M2 holes at 66 x 46
                for (x=[-33,33], y=[-23,23]) translate([x,y,0]) cylinder(d=6, h=back_t+8);
        }
        insert_holes();
        for (a=lid_boss_ang) rotate([0,0,a]) translate([Ri-6,0,D-10]) cylinder(d=1.7, h=11);
        if (type=="controller") for (x=[-33,33], y=[-23,23]) translate([x,y,back_t]) cylinder(d=1.7, h=9);
    }
}
module hex_lid(type="controller") {
    t = type=="sensor" ? 1.5 : wall_cover();
    difference() {
        union() {
            linear_extrude(t) hexagon(Fo);
            if (type=="sensor")   // LD2410C board frame (22 x 16 board) on the inside, centred low
                translate([0,-8,t-eps]) difference() { translate([-12.8,-9.8,0]) cube([25.6,19.6,3]); translate([-11.2,-8.2,-1]) cube([22.4,16.4,5]); }
        }
        for (a=lid_boss_ang) rotate([0,0,a]) translate([Ri-6,0,-1]) cylinder(d=2.4, h=t+2);
        if (type=="controller") for (i=[-3:3]) translate([i*9-1.5, 8, -1]) cube([3, 26, t+2]);   // vents
        if (type=="controller") translate([-6, -30, -1]) cube([12, 7, t+2]);                      // USB-C access
    }
}
function wall_cover() = 1.6;

// ------------------------------------------------ wall mount (French cleat)
module cleat_rail(len=rail_len) {    // printed on its back (wall side down) ; Y = up, Z = out of wall
    tab = 10;
    difference() {
        union() {
            // profile: wall side height rail_h - cleat_t, front side rail_h (45deg bevel rising to the front)
            rotate([90,0,90]) linear_extrude(len) polygon([[0,0],[0,cleat_t],[rail_h,cleat_t],[rail_h-cleat_t,0]]);   // (Y,Z) section
            // splice tab (male) on the right end
            translate([len-eps, rail_h/2-8-tab/2+5, 0]) splice_tab(cleat_t*0.6);
        }
        translate([0, rail_h/2-8-tab/2+5, -1]) splice_tab(cleat_t*0.6+2, grow=0.2);    // female on the left
        for (x=[30:60:len-20]) translate([x, (rail_h-cleat_t)/2, -eps]) {
            cylinder(d=4.6, h=cleat_t+1);                          // #8 screw
            translate([0,0,cleat_t-4]) cylinder(d1=4.6, d2=9.2, h=4.01);   // countersink
        }
    }
}
module splice_tab(h, grow=0) {
    linear_extrude(h) offset(delta=grow) polygon([[-eps,2],[6,0],[12,-2],[12,12],[6,10],[-eps,8]]);
}
module cleat_hanger() {   // screws to the back of a top-row cell; printed front face down
    hh = hanger_y1 - hanger_y0;
    difference() {
        rotate([90,0,90]) translate([0,0,-hanger_w/2]) linear_extrude(hanger_w)
            // Y-Z section: z = 0 at cell back, z = -cleat_t at the wall ; bevel tip (wall side) at bottom
            polygon([[cleat_t,0],[hh,0],[hh,-cleat_t],[0,-cleat_t]]);   // (Y,Z): wall-side tip low
        for (sx=[-1,1]) translate([sx*insert_x, insert_y-hanger_y0, -cleat_t-1]) {
            cylinder(d=3.4, h=cleat_t+2);
            cylinder(d=6.5, h=1+2.5);     // counterbore for M3 button head (wall side)
        }
    }
}
module standoff() {   // bottom-row spacer, same thickness as the cleat; optional #8 anti-lift screw
    difference() {
        translate([-hanger_w/2, insert_y-10, -cleat_t]) cube([hanger_w, 20, cleat_t]);
        for (sx=[-1,1]) translate([sx*insert_x, insert_y, -cleat_t-1]) { cylinder(d=3.4, h=cleat_t+2); cylinder(d=6.5, h=3.5); }
        translate([0, insert_y, -cleat_t-1]) cylinder(d=4.6, h=cleat_t+2);
        translate([0, insert_y, -4]) cylinder(d1=4.6, d2=9.2, h=4.01);
    }
}

// ------------------------------------------------ small parts
module led_diffuser() { cube([led_w + 2*diff_groove - 0.2, D-6, diff_t]); }

// fit coupon: two short rings with full joints so they can be slid together
module fit_coupon() {
    d = 16;
    hex_shell(depth=d, windows=true);
    translate([0, P+8, 0]) union() {
        hex_shell(depth=d, windows=false);
        intersection() { led_channel(); translate([-20,0,0]) cube([40,60,d]); }
    }
}

// ------------------------------------------------ starter layout
// 5 columns x 4 car cells (odd columns sit half a cell lower) + controller & sensor cells
layout_cols = 5; layout_rows = 4;
function is_top(c,r) = r == layout_rows-1;
