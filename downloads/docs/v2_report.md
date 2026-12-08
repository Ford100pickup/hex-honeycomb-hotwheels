# Honeycomb v2 (floor ribs, lip ramp, 2 mm lip): stock vs 6-wall slicing and bridge check

Inputs: the STL files in this download (watertight, re-rendered from the .scad sources).
Presets: Bambu Lab A1 0.4 nozzle, 0.20mm Standard @BBL A1, Bambu PETG Basic @BBL A1, Textured PEI, supports off.
The 6-wall preset is a copy of the stock process with only wall_loops changed from 2 to 6.
All 44 files (11 parts x 2 passes x project/gcode) pass the stock-preset verify.

## Per part
| Part | Stock min | Stock g | 6-wall min | 6-wall g |
|---|---|---|---|---|
| car_cell | 163.9 | 75.83 | 178.7 | 90.55 |
| controller_cell | 151.5 | 70.30 | 185.7 | 86.96 |
| controller_lid | 23.8 | 13.55 | 24.8 | 13.55 |
| sensor_cell | 148.2 | 69.46 | 183.6 | 86.11 |
| sensor_lid | 23.5 | 15.12 | 24.0 | 15.13 |
| blank_lid (qty 0) | 20.5 | 14.71 | 20.9 | 14.71 |
| led_diffuser | 2.1 | 0.68 | 2.1 | 0.68 |
| cleat_hanger | 14.5 | 5.49 | 16.6 | 8.10 |
| standoff | 15.8 | 6.01 | 18.1 | 8.99 |
| cleat_rail | 49.7 | 26.95 | 64.4 | 35.89 |
| fit_coupon | 105.6 | 55.49 | 115.1 | 61.51 |

## layout_5x4 (20 car, 1 controller cell + lid, 1 sensor cell + lid, 20 diffusers, 5 hangers, 5 standoffs, 4 rails)
| | no coupon | with coupon |
|---|---|---|
| Stock (2 walls) | 4017.3 min = 67.0 h, 1863.9 g | 4122.9 min = 68.7 h, 1919.4 g |
| 6-wall | 4465.2 min = 74.4 h, 2255.4 g | 4580.3 min = 76.3 h, 2316.9 g |

## Bridge checks (car_cell gcode)
- Floor underside, overhang-wall perimeters at z 13.4–15.0: 20–26 mm spans in both passes. The ribs split the 70–78 mm span.
- Floor underside, stock (2 walls): the slicer still labels internal "Bridge" infill 72–79 mm long at z 13.8–15.0.
  It is the solid infill of the thin (~2.4 mm) rear-stop band, laid along the band past the rib positions. So with 2 walls the floor underside
  still gets long bridge-type infill.
- Floor underside, 6-wall: no Bridge features there at all. The perimeters (20–26 mm max) are the only overhang features.
- Front lip: the old 92 mm lip bridge (z 57.6–58.0) is gone in both passes. The ramp measures 37.4° from horizontal.
  In stock, the ramp perimeters are labelled "Floating vertical shell" (about 90 mm long, z 56.0–57.6) because they sit on the steep floor-top edge.
  They are not Bridge. In 6-wall there are no bridge/overhang/floating features at the lip.

## Other notes
- Car access: with front_lip = 2, the lift needed to slide a car out over the lip drops from 3.0 to 2.0 mm (32x30 and 35x35 proxies, side section).
- Detent: dt_bump 0.2 gives a measured bump protrusion of about 0.19 mm on the rail tip.
- Every stock file lists "pre_start_fan_time" (value 2) as a project override of the system preset (system value 0). The earlier v1 stock files had the same.
  It is not a geometry or strength setting. The 6-wall files list "pre_start_fan_time;wall_loops".
