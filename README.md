# Hex Honeycomb Hot Wheels Wall: project website

A static website for a 3D-printable, wall-mounted honeycomb of interlocking hex cells for 1:64 die-cast cars, with per-cell WS2812B lighting, an mmWave presence sensor and WLED.

**Designed by Scott Mears ([@ford100pickup on MakerWorld](https://makerworld.com/en/@ford100pickup)).**

## What's here

| Path | Contents |
|---|---|
| `index.html` | Home: hero, gallery, features, specs, links to the guides |
| `parts.html` | Bill of materials: printed parts (sliced times and weights), electronics and hardware with prices and links, power math |
| `print.html` | Bambu A1 print settings, 6 wall loops, print order, filament by colour, `dt_bump` / `front_lip` / `dt_clr` tweaks |
| `assembly.html` | Step-by-step assembly with renders and diagrams |
| `wiring.html` | Controller schematic, power injection, serpentine data path, JST pinout |
| `wled.html` | WLED setup: 60 LEDs on GPIO16, 4,500 mA limiter, LD2410C as a PIR button, presets, segments |
| `downloads.html` | STL, OpenSCAD, sliced 3MF and docs, plus a single zip |
| `customize.html` | OpenSCAD parameters and how to grow to a 6 × 5 wall |
| `404.html` | Not-found page (GitHub Pages uses it automatically) |
| `assets/css/style.css`, `assets/js/main.js` | All styling and the small script (menu, lightbox, copy buttons). No frameworks, no CDNs. |
| `assets/img/renders/` | Blender Cycles renders: full-size JPG (1920 px) plus 1400 px JPG/WebP and 800 px WebP |
| `assets/img/diagrams/` | Wiring and assembly diagrams (SVG) |
| `assets/img/parts/` | Part thumbnails rendered from the STLs |
| `assets/img/og-image.jpg` | 1200 × 630 social preview image |
| `downloads/` | `stl/`, `scad/`, `sliced/` (Bambu A1, 6 wall loops), `docs/`, `blender/render_site.py`, `hex-honeycomb-hotwheels.zip` |
| `.nojekyll` | Tells GitHub Pages to serve the files as-is |

Everything uses relative paths, so the site works from any sub-path (for example `https://<user>.github.io/<repo>/`) and when opened locally.

## Preview locally

```sh
cd hotwheels-rack-site
python3 -m http.server 8000
# open http://localhost:8000
```

## Publish on GitHub Pages

1. Create a repository and push the contents of this folder to the `main` branch (the folder's contents at the repo root, so `index.html` is at the top level).
2. In the repository, open **Settings → Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**, branch `main`, folder `/ (root)`, and save.
4. The site appears at `https://<user>.github.io/<repo>/` after a minute or two.

There is no build step. Every file is under GitHub's 50 MB warning size; the largest is the downloads zip (about 4.7 MB).

Optional: the Open Graph tags use a relative image path (`assets/img/og-image.jpg`). Some social sites only read absolute URLs, so once the final URL is known you can replace `content="assets/img/og-image.jpg"` with the full URL in each page's `<head>`.

## Not included

- The Blender scenes (`HWH_with_cars.blend`, about 30 MB, and the earlier wall scene, about 6 MB) are left out to keep the repository small. The renders were made from the first with `downloads/blender/render_site.py`.

## Credits

- Design: Scott Mears (@ford100pickup on MakerWorld).
- Hot Wheels is a trademark of Mattel. This is an independent fan project, not affiliated with Mattel.

## License

The design files and documentation are licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) (Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International). See the [LICENSE](LICENSE) file for the full license text.
