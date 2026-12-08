# Hot Wheels Hex Honeycomb Wall Display

The current design is a wall-mounted honeycomb of interlocking hex cells, with one car per cell. The earlier shelf-rack design is kept unchanged in `old/`.

## Files
- `scad/hex_lib.scad`: the parametric library. All dimensions are at the top.
- One file per part: `car_cell`, `controller_cell`, `sensor_cell`, `controller_lid`, `sensor_lid`, `blank_lid`, `led_diffuser`, `cleat_rail`, `cleat_hanger`, `standoff`, `fit_coupon`.
- `scad/layout_5x4.scad`: the starter layout preview (`layout_cols`, `layout_rows`).
- `stl/`: every part, rendered from the .scad files.
- `renders/`: part previews, `car_cell_sections.png` (car fit), `layout_5x4_openscad.png`, and `honeycomb_5x4_blender.png`.
- Blender scenes are not included in this download (size).
- `parts-list.md`: the BOM, PSU sizing and filament estimates. `filament_estimates.json` has the per-part estimates.

## Geometry
- **Axes:** X runs across the wall, Y up the wall, Z out of the wall. The back plate sits at z=0, which is also the print bed.
- **Cell:** flat-top hex, F=90 inner flat-to-flat (94.8 outer, 109.5 vertex-to-vertex), D=60 deep, 2.4 mm walls.
- **Pitch:** 95 mm between neighbours. Columns are 82.27 mm apart, and odd columns sit 47.5 mm lower.
- **Joints:** sliding dovetails run along Z. The 3 upper faces have male rails; the 3 lower faces have female grooves.
  - Two neighbours are just a translation, with no rotation, so any cell slides out the front.
  - The fit uses 0.20 mm clearance per side (`dt_clr`; use 0.15 for snug), with a **0.2 mm** bump/dimple detent (`dt_bump` = 0.2, lowered from 0.3; or `dt_magnets=true`).
  - The bump rubs about 54 mm of groove before it clicks, so expect a firm push. If 0.2 feels too loose, set `dt_bump` back to **0.29**.
  - A geometric interference check of the male and female faces came out clean.
- **Floor:** tilted 12° (`floor_tilt`), with a 6 mm rear stop and a **2 mm front lip** (`front_lip` = 2, lowered from 3 so cars up to ≈ 35 mm tall lift over it). A 12 mm wire gutter sits behind the stop, with a 10 × 11 window in every face.
- **Printability fixes (folded into `car_cell`):**
  - **Gutter ribs:** two 1.6 mm ribs at X = −12 and X = +14 (`floor_ribs`, `rib_x`, `rib_t`). They stand on the back plate inside the wire gutter and run up to the underside of the rear stop. They cut that 70–78 mm bridge to 20–26 mm, and the gutter stays open between the ribs for wiring. Their Y/Z section is fitted to the default floor (`floor_h_back`=24, `floor_tilt`=12, `gutter`=12, `floor_t`=2.4), so re-fit it if you change those.
  - **Front-lip ramp:** the inside ledge of the front lip is now a ramp (`lip_ramp` = 3.5 × `front_lip`/3 = 2.33 mm along the floor). It keeps the slope of the tested fix (3.5 mm at a 3 mm lip), about 35–37° from horizontal as printed. That removes the ≈ 92 mm lip-ledge bridge. A seated car doesn't touch the ramp.
- **LED channel:** two ceiling ribs, 10.6 wide (`led_sleeved=true` for 12.6). The 0.8 mm diffuser slides in from the front.

## Slicer results (v2 with the rib and ramp fixes)
Bambu A1, 0.4 nozzle, 0.20 mm Standard @BBL A1, Bambu PETG Basic, textured PEI, no supports, cells back-plate down.
- **Print with 6 wall loops** on a copy of the process preset (only `wall_loops` changed from 2 to 6).
- **Car cell:** 178.7 min, 90.55 g (6 walls). Stock 2-wall: 163.9 min, 75.83 g.
- **5 × 4 total (6 walls):** **74.4 h, 2,255 g**, or **76.3 h, 2,317 g** with the fit coupon.
- Full per-part numbers: `v2_report.md`.

## Wall mount and load path
- There are two 45° cleat rails (2 × 240 mm segments each, spliced). Screw them level with #8 flat-heads every 60 mm, into studs or anchors.
  - The upper rail catches the even columns; the lower rail, 47.5 mm down, catches the odd columns.
  - Lay out the rails with the layout file: rail y = top-cell y − 14 − 20.
- Each column's top cell carries a `cleat_hanger` (2 × M3 heat-set + M3×12). Each column's bottom cell carries a `standoff` (optional #8 anti-lift).
- The other cells hang on the dovetails. To remove a cell, pull it forward. For a top cell, lift it slightly off the cleat first.

## Electrical
- **Data:** ESP32 GPIO16 → 74AHCT125 → 330 Ω → cell (0,0) DIN. The data then snakes: column 0 goes up, column 1 down, column 2 up, column 3 down, column 4 up. That's 60 LEDs.
- **Power:**
  - The supply is a GST60A05-P1J 5 V 6 A, through a 5 A ATO fuse, onto the WAGO bus in the controller cell (1000 µF across it).
  - An 18 AWG pair runs through the bottom-row gutters, with a WAGO tap at each column's bottom cell. That's 12 LEDs per injection.
- **Brightness limit:** WLED ABL at 4,500 mA.
- **Sensor:** LD2410C OUT → GPIO13, through cell (1,0). WLED Button 0 type "PIR sensor".

## Print and assembly order
1. Print `fit_coupon`, slide it together, and tune `dt_clr` / `dt_bump` if needed.
2. Print one `car_cell` and check that a car sits on the floor.
3. Print the rest with **6 wall loops** (copy of the process preset): cells back-down with no supports, lids and hangers face-down, rails flat.
4. Press in the heat-sets, fit the strips and JST pigtails, and slide in the diffusers.
5. Hang the rails, hang the top cells, then slide the rest of each column in from below or the front.
6. Wire the bus and taps last, power up, and set the ABL before turning on full white.
