# Hot Wheels Hex Honeycomb Wall Display — Parts List

**Prices checked 7 Dec 2026** with a store-catalog / web search. They change often. "Not confirmed" means I didn't find a matching listing with a price. **Nothing has been bought or ordered.**
The **Reused?** column says whether an item was already on the previous (shelf-rack) parts list, which is kept in `old/parts-list.md`.

**Reference build:** the **5 × 4 starter honeycomb**: 20 car cells, plus a controller cell under column 0 and a sensor cell under column 2 (22 cells). This is the build shown in the Blender render. A **6 × 5 (30-car)** expansion is covered under each section.

## Cell and capacity

| Item | Value |
|---|---|
| Cell shape | Flat-top hexagon. **90 mm inner flat-to-flat**, 94.8 mm outer flat-to-flat, 109.5 mm vertex-to-vertex. **60 mm deep** (out from the wall), including a 2.4 mm back plate. **2.4 mm structural walls.** |
| Grid pitch | 95 mm centre-to-centre between neighbours (0.2 mm face gap). Columns are 82.3 mm apart. Odd columns sit half a cell (47.5 mm) lower. |
| Car bay | One loose 1:64 car per cell, **lying horizontally with its side profile facing out**. The floor tilts back **12°** (`floor_tilt`, parametric 10–15°) so the car leans toward the wall. There's a 6 mm rear stop and a **2 mm front lip** as the wheel stop (`front_lip` = 2, lowered from 3 so cars up to ≈ 35 mm tall clear). The lip's inside face is a ramp ≈ 35–37° from horizontal (ramp fix). The floor is ≈ 80 mm wide at the back and widens toward the front; there is ≈ 50–60 mm clear height from the floor up to the LED ribs (≈ 60 at the back, ≈ 50 at the front lip). A 75 mm car fits; see `renders/car_cell_sections.png`. |
| Joints | A **sliding dovetail on all 6 faces**: male rails on the 3 upper faces, female grooves on the 3 lower faces. Rails run front-to-back (along Z), so any cell slides straight out from the front. Dovetail rules: 15° flank, 3.0 mm deep, 8 mm neck, **0.20 mm clearance per side**, 0.5 mm lead-in, and a **0.2 mm** printed bump/dimple detent (`dt_bump` = 0.2, lowered from 0.3; go back to 0.29 if the click is too loose) (optional 3 × 1 mm magnets via `dt_magnets=true`). |
| Lighting | A ceiling LED channel in every car cell (10.6 mm wide; 12.6 mm with `led_sleeved=true`) with a slide-in 0.8 mm diffuser. **3 WS2812B per cell** (`leds_per_cell`, 3–6). |
| Wiring | A 12 mm gutter behind the rear stop, with a **10 × 11 mm window in every face**, so JST-SM 3-pin pigtails and the 18 AWG bus pass from cell to cell. |
| 5 × 4 overall | ≈ **438.5 W × 522 H mm** including the utility cells (the car area is ≈ 427.5 H). It stands **70 mm off the wall** (10 mm cleat + 60 mm cell). **20 cars.** |
| 6 × 5 expansion | ≈ 521 W × 617 H mm, **30 cars.** Add a column and a row; nothing else changes except the PSU note in §5. |
| Largest print | Cell: 109.5 × 98.3 × 60 mm. Cleat rail segment: 252 × 30 × 10 mm. **Every part fits the A1's 256 mm bed.** |

## 1. Printed parts

Weights are **computed estimates, not slicer output**. Method: STL volume and surface area via trimesh. Shell = area × 1.6 mm (1.2 mm on parts under 20 cm³), plus 15% infill of the remaining volume, times 1.27 g/cm³ for PETG. A cell is almost all 2.4 mm walls, so its estimate is close to fully solid.

| Part (.scad → .stl) | Material (Scott's stock) | Bed footprint (mm) | g each (est.) | Qty 5×4 | Qty 6×5 |
|---|---|---|---|---|---|
| `car_cell`: hex shell, 6 dovetails, 12° floor, LED channel, wiring windows, 2 M3 insert bosses, 2 gutter ribs under the rear stop (gutter rib fix) | PETG HF dark blue | 109.5 × 98.3 × 60 | 103.5 | 20 | 30 |
| `controller_cell`: same shell, with perfboard standoffs (66 × 46 M2) and 3 M2 lid bosses | PETG HF gray | 109.5 × 98.3 × 60 | 99.9 | 1 | 1 |
| `controller_lid`: front cover with vents and a USB-C cutout | PETG HF gray | 109.5 × 94.8 × 1.6 | 14.5 | 1 | 1 |
| `sensor_cell`: same shell with 3 M2 lid bosses | PETG HF gray | 109.5 × 98.3 × 60 | 98.9 | 1 | 1 |
| `sensor_lid`: 1.5 mm face (the radar sees through it) with an LD2410C frame. Print face-down. | PETG HF black or gray | 109.5 × 94.8 × 4.5 | 15.3 | 1 | 1 |
| `blank_lid`: optional cover for an empty cell | PETG HF gray | 109.5 × 94.8 × 1.6 | 15.8 | 0 | 0 |
| `led_diffuser`: 0.8 mm slide-in strip | **White/natural PETG** | 11.6 × 54 × 0.8 | 0.6 | 20 | 30 |
| `cleat_hanger`: 45° French-cleat hook. 2 × M3 into each top cell of a column. | PETG HF black | 64 × 22 × 10 | 7.6 | 5 | 6 |
| `standoff`: 10 mm spacer for the bottom cell of each column, with an optional #8 anti-lift hole | PETG HF black | 64 × 20 × 10 | 8.3 | 5 | 6 |
| `cleat_rail`: 45° wall cleat, 240 mm segment with a splice tab and #8 countersinks every 60 mm. 2 segments per rail, 2 rails. | PETG HF black | 252 × 30 × 10 | 45.4 | 4 | 6 (3 per rail) |
| `fit_coupon`: two 16 mm-deep hex rings with one male–female joint, the detent and the LED channel. **Print first.** | PETG HF | 109.5 × 201.3 × 16 | 77.0 | 1 | – |

| Filament totals (est.) | PETG (structural colours) | White/natural PETG |
|---|---|---|
| **One car cell** (cell + diffuser) | **≈ 104 g** | ≈ 0.6 g |
| **5 × 4 starter** (20 car + 2 utility cells, lids, 5 hangers, 5 standoffs, 4 rail segments) | **≈ 2.56 kg** | ≈ 13 g |
| Fit coupon | ≈ 77 g | – |
| **5 × 4 including coupon** | **≈ 2.64 kg** (≈ 2.1 kg of it is the dark-blue car cells) | ≈ 13 g |
| 6 × 5 (30 cars), no coupon | ≈ 3.65 kg | ≈ 18 g |

> **Slicing notes:** 0.4 nozzle on textured PEI. Print every cell **back plate down**: the dovetails are extruded in Z, so they need no supports. **Print with 6 wall loops** (≈ 2.6 mm) on a copy of the process preset. The stock 0.20 Standard preset uses only 2 loops (≈ 0.9 mm of solid perimeter), which is weak for a honeycomb that hangs from its top cells. 6 loops will raise both weight and print time. The two gutter ribs cut the rear-stop underside bridge from 70–78 mm to 20–26 mm, and the front-lip ramp removes the ≈ 92 mm lip-ledge bridge. A 0.4 mm elephant-foot relief is already modelled on the first layer. Lids and hangers print face down. Filament for the diffusers (white/natural PETG) isn't priced: Scott doesn't have it yet.


### Slicer results (v2, 6 wall loops)

Bambu A1, 0.20 mm Standard with `wall_loops` = 6, Bambu PETG Basic, no supports, cells back-plate down. The "g each (est.)" column above is an older volume estimate; use these sliced figures.

| Part | Time | Weight |
|---|---|---|
| car_cell | 178.7 min | 90.55 g |
| controller_cell | 185.7 min | 86.96 g |
| controller_lid | 24.8 min | 13.55 g |
| sensor_cell | 183.6 min | 86.11 g |
| sensor_lid | 24.0 min | 15.13 g |
| blank_lid | 20.9 min | 14.71 g |
| led_diffuser | 2.1 min | 0.68 g |
| cleat_hanger | 16.6 min | 8.10 g |
| standoff | 18.1 min | 8.99 g |
| cleat_rail | 64.4 min | 35.89 g |
| fit_coupon | 115.1 min | 61.51 g |

| 5 × 4 total | Time | Weight |
|---|---|---|
| Without coupon | **74.4 h** | **2,255 g** |
| With coupon | **76.3 h** | **2,317 g** |

## 2. LEDs and light

**5 V WS2812B, 60 LEDs/m, 10 mm white PCB, IP30**, same as before. Each car cell takes a 3-LED (50 mm) piece in the ceiling channel, lighting the car from above and in front. That's **60 LEDs = 1.0 m for 5 × 4** and 90 LEDs = 1.5 m for 6 × 5. **WS2815 (12 V)** or **SK6812 RGBW** at 5 V are still options with the same wiring.

| Item | Spec | Qty (5×4) | Price (looked up) | Source | Reused? |
|---|---|---|---|---|---|
| WS2812B strip | 5 V, 60 LED/m, 10 mm, IP30. Needs 1.0 m, cut into 20 × 3-LED pieces. | 1 reel (1 m is enough; 5 m leaves spares) | **Not confirmed** for the 60/m variant. The BTF-LIGHTING store lists the product from $7.99 (1 m, 30/m variant). ALITOVE 16.4 ft **IP67** is $23.99 (needs `led_sleeved=true`). | btf-lighting.com/products/ws2812b-rgb-addressable-led-strip-dc5v · alitove.com | Reused (same item) |
| Diffuser | Printed white/natural PETG, 0.8 mm (part above) | 20 | Filament not priced | – | Reused (re-shaped) |
| Electrolytic capacitor | 1000 µF 10 V across 5 V/GND at the strip feed in the controller cell | 1 | $5.99 / 15-pack (ALLECIN) | amazon.com/dp/B0CMQCC5D3 | Reused |
| Data resistor | 330 Ω ¼ W, in series at the first pixel's DIN | 1 | $5.49 / 100 (EDGELEC) | amazon.com/dp/B07HDFFN81 | Reused |

## 3. Motion sensing

**HLK-LD2410C mmWave**, now in its own hex **sensor cell** at the bottom of column 2. It sits behind the 1.5 mm PETG lid face, so there's no hole and nothing visible. It detects people standing still, so the lights stay on while someone looks at the cars.
- **Wiring:** OUT (3.3 V logic) goes to ESP32 GPIO13. It's a 3-wire lead (5 V, GND, OUT) through the shared face of cell (1,0) into the controller cell.
- **WLED setup:** LED Preferences → Button 0 → type **"PIR sensor"**. Off→On applies a warm-white preset with a 1–2 s fade; On→Off applies the Off preset. Set the hold time in the HLKRadarTool app.

| Item | Spec | Qty | Price (looked up) | Source | Reused? |
|---|---|---|---|---|---|
| **HLK-LD2410C** | 24 GHz mmWave presence, 5 V, OUT pin + UART | 1 (3-pack gives spares) | $18.99 / 3-pack (XIITIA) · $11.99 single (EC Buying) | amazon.com/dp/B0CH8CRDS6 · amazon.com/dp/B0BXDLHHH2 | Reused |

## 4. Controller

The controller goes in its own hex **controller cell** at the bottom of column 0, on a perfboard on four 8 mm M2 standoffs. The front lid has vents and a USB-C cutout for flashing.

| Item | Spec | Qty | Price (looked up) | Source | Reused? |
|---|---|---|---|---|---|
| ESP32 dev board | ESP-WROOM-32 DevKit (30-pin), flashed with WLED | 1 | $9.99 (HiLetgo) | amazon.com/dp/B0718T232Z | Reused |
| Level shifter | SN74AHCT125N. 5 V supply, OE to GND; GPIO16 → 1A → 1Y → 330 Ω → DIN | 1 | $7.99 / 10 | amazon.com/dp/B08R6BCSYC | Reused |
| Perfboard | 50 × 70 mm double-sided (M2 holes at 66 × 46, matching the cell standoffs) | 1 | $6.99 / 10 | amazon.com/dp/B0DQBXGP88 | Reused |

## 5. Power

**PSU sizing (5 × 4):**
- **Load:** 20 cells × 3 = **60 WS2812B**.
- **Full white:** 60 × 60 mA (worst case) = **3.6 A**. Add the ESP32 and LD2410C at ≈ 0.35 A for **≈ 3.95 A (≈ 20 W)**. With +20% headroom that's **≈ 4.74 A**.
  - At typical display brightness (warm white, ~40%) the draw is ≈ 1.5–2 A.
- **Choice: Mean Well GST60A05-P1J, 5 V 6 A (30 W) desktop brick.**
  - It has a C14 inlet, so **no mains wiring** is needed: the old LRS-75-5's open screw terminals are gone.
  - The 2.1 × 5.5 barrel output feeds an 18 AWG barrel pigtail in the controller cell. A 5.5 × 2.1 barrel is good for ≈ 5 A, which the WLED limiter keeps it under.
- **WLED:** set the automatic brightness limiter to **4,500 mA**.
- **Wiring:**
  - PSU barrel → 18 AWG pigtail → **5 A ATO inline fuse** → WAGO 5 V and GND bus in the controller cell (1000 µF across it).
  - An **18 AWG pair runs along the bottom-row gutters**: controller → (1,0) → (2,0) → (3,0) → (4,0), plus a short branch up into (0,0).
  - Each column's bottom cell gets a WAGO 221 tap feeding its strip, so every column of 4 cells (12 LEDs, 0.72 A) is injected at its base. The 22 AWG JST leads carry that current up the column.
  - Serpentine hops can keep their 5 V lead (one fuse, one supply).
  - Worst case is 12 LEDs per injection point, well under 60. Drop is < 0.1 V.
- **6 × 5 (30 cars):** 90 LEDs gives 5.4 A + 0.35 A = **5.75 A at full white, 6.9 A with headroom**. That's over the GST60A05's comfortable range. Either:
  - keep the GST60A05 and cap the WLED limiter at ≈ 5,000 mA (full white would never be reached, and display brightness is ~2.5 A anyway), **or**
  - use the old list's **LRS-75-5 (14 A)** in a covered enclosure.

| Item | Spec | Qty | Price (looked up) | Source | Reused? |
|---|---|---|---|---|---|
| **PSU** | Mean Well **GST60A05-P1J**, 5 V **6 A** 30 W, C14 inlet, 2.1 × 5.5 mm barrel (centre +) | 1 | **$19.83** (powersupplymall.com) · $19.40 + shipping (DigiKey / Mouser) | powersupplymall.com · digikey.com · mouser.com | **New** (replaces LRS-75-5) |
| PSU alternative for 30+ cells | Mean Well LRS-75-5, 5 V 14 A, screw terminals (needs a terminal cover) | (0) | $17.70 (TRC Electronics) | trcelectronics.com | Reused (alternative only) |
| AC cord | 3-prong 18 AWG IEC C13, 6 ft. **Used intact** in the GST60A05's C14 inlet. | 1 | $6.20 (Amazon Basics) | amazon.com/dp/B072BYGKZZ | Reused (no longer cut) |
| Barrel pigtail | 18 AWG, 5.5 × 2.1 mm, 5 A, 10 pairs. Use a female one at the controller cell. | 1 pack | **$9.29** (MILAPEAK) | amazon.com/dp/B072BXB2Y8 | **New** |
| Inline fuse holder | 16 AWG ATO/ATC, 4-pack with 20 fuses (3–15 A). Use **one with a 5 A fuse** at the PSU output. | 1 pack | $7.99 (Anyongora) | amazon.com/dp/B0F6NPV287 | Reused |
| Bus connectors | WAGO 221 assortment: 221-415 at the controller bus, 221-413 as column taps | 1 | $21.45 / 28 pc | amazon.com/dp/B0CJ5QF3VX | Reused |

## 6. Wiring and connectors

| Item | Spec | Qty | Price (looked up) | Source | Reused? |
|---|---|---|---|---|---|
| JST-SM 3-pin pigtail pairs | 22 AWG, 15 cm, M/F. One pair per car cell (in and out of each 3-LED piece) plus the controller lead: **21 for 5 × 4**, 31 for 6 × 5. Each cell-to-cell hop is one plug through a face window. | 30 pairs (20 + 10) | $9.99 / 20 pr (BTF, pennypart.com) **+** $8.99 / 10 pr (btf-lighting.com) | pennypart.com · btf-lighting.com/products/ledjst-connector | 20-pack reused; **10-pack new** |
| 18 AWG stranded tinned copper | Bottom-row power bus: ≈ 0.8 m red + 0.8 m black for 5 × 4. Use yellow for the sensor lead. | 1 kit (6 × 13.2 ft) | $16.39 (TUOFENG) | amazon.com/dp/B07G744V5Z | Reused |
| Heat-shrink, solder | Splices at the strip pads | – | Assumed on hand | – | – |

## 7. Wall mount and hardware

**Load path:** each column hangs from its **top cell**, through a printed 45° **cleat hanger** on 2 × M3 heat-set inserts, onto a **printed 45° French-cleat rail** screwed to studs or anchors.
- There are **two rails**, 47.5 mm apart in height: the upper one catches the even columns, the lower one the odd columns.
- Every other cell hangs off the dovetails: each cell's weight goes up through its upper faces to the cell above.
- The **bottom cell of each column** sits on a 10 mm **standoff**, which keeps the panel parallel to the wall and takes the tipping moment. It can take an optional #8 anti-lift screw.
- **Weight:** ≈ 104 g per cell plus a ≈ 30–60 g car is ≈ **3.3 kg for 5 × 4** and ≈ 4.8 kg for 30 cells. That's ≈ 0.65 kg per hanger, **8 #8 screws per rail**.
- Cells still pull straight out from the front: the hanger is on the back plate, so the top cell lifts off the cleat.

| Item | Spec | Qty (5×4) | Price (looked up) | Source | Reused? |
|---|---|---|---|---|---|
| M3 heat-set inserts | 4.0 mm hole, 4.5 deep, in the cell back bosses: 2 per hanger + 2 per standoff | 20 | $8.99 / 100 | amazon.com/dp/B0CS6VZYL8 | Reused |
| M3 screws | **M3 × 12** button head (hanger and standoff to cell; in the kit) | 20 | $8.99 / 630-pc kit | amazon.com/dp/B0F3CZB3RH | Reused |
| M2 self-tapping screws | M2 × 6 into 1.7 mm pilots: 3 per utility lid (6) + perfboard (4) | 10 | $4.40 / 50 (BAUM MFG) | baummfg.com | Reused |
| Wall anchors + #8 screws | Self-drilling drywall anchors. Use **flat-head** #8 in the rail countersinks: 4 per rail segment (16), + 5 optional anti-lift. **Use studs where you can.** | 16–21 | $9.99 / 120 pc (Vazyro #8 × 1-1/4") | amazon.com/dp/B0HBQ8TK9H | Reused |
| Disc magnets 3 × 1 mm (**optional**) | Joint detent if the printed bump is too weak: `dt_magnets=true`, 1 per rail and 1 per groove (6 per cell) | up to 132 (the kit’s 100 covers ~16 cells; only fit the exposed or loose joints) | $13.99 (mixed kit with 100 × 3 × 1 mm) | amazon.com/dp/B0CHSDVZ3L | Reused (optional) |
| ~~6 × 3 magnets, bumper feet~~ | No longer needed: no stacking pins and no desk base | 0 | – | – | Dropped |

## Approximate electronics and hardware cost (5 × 4), from the prices above

About **$187.94**, counting one of each pack listed with the GST60A05-P1J at $19.83 and the C13 cord.
- **New items: $38.11** (GST60A05-P1J $19.83 + barrel pigtails $9.29 + 10 extra JST pairs $8.99).
- **Reused items from the previous list: $149.83.**
- **Not included:**
  - the WS2812B reel (price not confirmed; ALITOVE IP67 is $23.99)
  - the optional 3 × 1 magnets ($13.99)
  - white PETG, and any extra PETG spools (≈ 2.6 kg of structural PETG; Scott's spool count isn't known)
- Many packs leave large spares.
