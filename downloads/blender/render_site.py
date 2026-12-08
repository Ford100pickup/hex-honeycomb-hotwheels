# Site renders from HWH_with_cars.blend.  usage: blender -b HWH_with_cars.blend --python render_site.py -- SHOT [WxH] [samples]
import bpy, bmesh, math, sys, os, colorsys
from mathutils import Vector
argv = sys.argv[sys.argv.index("--")+1:]
SHOT = argv[0]
RES = tuple(int(v) for v in argv[1].split("x")) if len(argv) > 1 else (1920, 1280)
SAMPLES = int(argv[2]) if len(argv) > 2 else 128
OUT = os.environ.get("OUTDIR", "/workspace/hotwheels-rack-site-work/renders")
scn = bpy.context.scene
S = 0.001
O = bpy.data.objects
CX, CZ = 0.1645, 0.095

def light_scale(f):
    for n in ("key", "fill", "top"): O[n].data.energy *= f
def world(rgb=None, strength=None):
    bg = scn.world.node_tree.nodes["Background"]
    if rgb: bg.inputs[0].default_value = (*rgb, 1)
    if strength is not None: bg.inputs[1].default_value = strength
def led(strength=None, rgb=None):
    em = bpy.data.materials["LED diffuser"].node_tree.nodes["Emission"]
    if strength is not None: em.inputs["Strength"].default_value = strength
    if rgb: em.inputs["Color"].default_value = (*rgb, 1)
def area(name, loc, size, energy, target, rgb=(1, 1, 1)):
    bpy.ops.object.light_add(type='AREA', location=loc); L = bpy.context.object; L.name = name
    L.data.energy = energy; L.data.size = size; L.data.color = rgb
    cn = L.constraints.new('TRACK_TO'); cn.target = target; cn.track_axis = 'TRACK_NEGATIVE_Z'; cn.up_axis = 'UP_Y'
    return L
def empty(name, loc):
    e = O.new(name, None); scn.collection.objects.link(e); e.location = loc; return e
def cam(name, target, loc, lens=50, fstop=None, focus=None):
    cd = bpy.data.cameras.new(name); c = O.new(name, cd); scn.collection.objects.link(c)
    c.location = loc; cd.lens = lens; cd.sensor_width = 36
    cn = c.constraints.new('TRACK_TO'); cn.target = target; cn.track_axis = 'TRACK_NEGATIVE_Z'; cn.up_axis = 'UP_Y'
    if fstop:
        cd.dof.use_dof = True; cd.dof.focus_object = focus or target; cd.dof.aperture_fstop = fstop
    scn.camera = c; return c
def orbit(target_loc, az, dist, h):
    a = math.radians(az)
    return (target_loc[0] - dist * math.sin(a), target_loc[1] - dist * math.cos(a), target_loc[2] + h)
def box(name, size, center, mat, parent):
    bm = bmesh.new(); bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts: v.co = Vector((v.co.x*size[0], v.co.y*size[1], v.co.z*size[2])) + Vector(center)
    me = bpy.data.meshes.new(name); bm.to_mesh(me); bm.free(); me.materials.append(mat)
    o = O.new(name, me); scn.collection.objects.link(o); o.parent = parent; return o
def cyl(name, d, h, center, mat, parent, axis='Z'):
    bm = bmesh.new(); bmesh.ops.create_cone(bm, cap_ends=True, segments=32, radius1=d/2, radius2=d/2, depth=h)
    for v in bm.verts: v.co += Vector(center)
    me = bpy.data.meshes.new(name); bm.to_mesh(me); bm.free(); me.materials.append(mat)
    for p in me.polygons: p.use_smooth = True
    o = O.new(name, me); scn.collection.objects.link(o); o.parent = parent; return o
def mat(name, rgb, rough=0.4, metal=0.0, emit=None, es=0):
    m = bpy.data.materials.new(name); m.use_nodes = True; b = m.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*rgb, 1); b.inputs["Roughness"].default_value = rough; b.inputs["Metallic"].default_value = metal
    if emit:
        b.inputs["Emission Color"].default_value = (*emit, 1); b.inputs["Emission Strength"].default_value = es
    return m

wall = O["drywall"]
tgt = O["tgt"]

if SHOT == "hero":
    light_scale(0.2); world(strength=0.01); led(36)
    t = empty("t_hero", (CX - 0.17, -0.03, CZ - 0.005))
    cam("cam_hero", t, orbit((CX, -0.03, CZ), 20, 1.0, -0.06), lens=38, fstop=8)
    scn.view_settings.exposure = 0.25
elif SHOT == "threeq":
    t = empty("t_3q", (CX, -0.03, CZ))
    cam("cam_3q2", t, orbit(t.location, -34, 1.15, 0.22), lens=50, fstop=11)
elif SHOT == "closeup":
    light_scale(0.22); world(strength=0.01); led(40)
    t = empty("t_cu", (0.165, -0.04, 0.183))
    cam("cam_cu", t, orbit(t.location, 14, 0.30, 0.035), lens=60, fstop=5.6)
    scn.view_settings.exposure = 0.3
elif SHOT == "slideout":
    f = O["cell_2_1"]; f.location.y -= 0.050
    t = empty("t_so", (0.20, -0.06, 0.10))
    cam("cam_so", t, orbit(t.location, -52, 0.60, 0.14), lens=50, fstop=8)
elif SHOT == "back":
    wall.hide_render = True
    world(rgb=(0.035, 0.04, 0.05), strength=1.0)
    t = empty("t_back", (CX, 0.0, CZ + 0.02))
    a = math.radians(205); dist = 1.05
    cam("cam_back", t, (CX - dist*math.sin(a), -dist*math.cos(a), CZ + 0.30), lens=50, fstop=11)
    area("back_key", (CX + 0.7, 0.9, 0.9), 1.2, 15, t, (1.0, 0.95, 0.9))
    area("back_fill", (CX - 0.9, 0.7, 0.1), 1.4, 5, t, (0.85, 0.9, 1.0))
    area("back_rim", (CX, 0.3, 1.2), 1.0, 6, t)
elif SHOT in ("dark", "rainbow"):
    light_scale(0.035); world(strength=0.003); led(44)
    if SHOT == "rainbow":
        for o in O:
            if o.name.startswith("diffuser") and o.parent and o.parent.name.startswith("cell_"):
                _, c, r = o.parent.name.split("_"); c, r = int(c), int(r)
                h = ((c * 0.17 + r * 0.06) % 1.0)
                rgb = colorsys.hsv_to_rgb(h, 0.85, 1.0)
                m = bpy.data.materials["LED diffuser"].copy(); m.name = f"led_{c}_{r}"
                m.node_tree.nodes["Emission"].inputs["Color"].default_value = (*rgb, 1)
                o.data = o.data.copy(); o.data.materials[0] = m
    t = empty("t_dark", (CX, -0.03, CZ + 0.01))
    cam("cam_dark", t, orbit(t.location, -14, 1.02, 0.03), lens=45, fstop=8)
    scn.view_settings.exposure = 0.6
elif SHOT == "exploded":
    for o in O:
        if o.type in ('MESH', 'LIGHT'): o.hide_render = True
    world(rgb=(0.02, 0.024, 0.032), strength=1.0)
    M_RACK = bpy.data.materials["PETG charcoal"]; HY = float(os.environ.get("HY","40"))
    cellmesh = O["car_cell_0_0"].data; hangmesh = O["hanger_0"].data
    fr = O.new("xfr", None); scn.collection.objects.link(fr)
    fr.location = (2.0, 0, 0); fr.rotation_euler = (math.radians(90), 0, 0); fr.scale = (S, S, S)
    def inst(me, nm, loc):
        o = O.new(nm, me); scn.collection.objects.link(o); o.parent = fr; o.location = loc; return o
    inst(cellmesh, "x_cell", (0, 0, 0))
    inst(hangmesh, "x_hanger", (0, -14 + HY, -52))
    brass = mat("brass", (0.80, 0.55, 0.22), 0.3, 1.0)
    steel = mat("steel", (0.05, 0.05, 0.055), 0.35, 1.0)
    pcbw = mat("strip_pcb", (0.75, 0.75, 0.72), 0.45)
    ledm = mat("led_pkg", (0.95, 0.95, 0.95), 0.2, emit=(1.0, 0.9, 0.78), es=2.5)
    diffm = bpy.data.materials["LED diffuser"]
    for sx in (-20, 20):
        cyl(f"insert{sx}", 4.6, 5.0, (sx, HY, -24), brass, fr)
        cyl(f"screw{sx}", 3.0, 12.0, (sx, HY, -84), steel, fr)
        cyl(f"head{sx}", 5.7, 1.7, (sx, HY, -91), steel, fr)
    dz = 58
    box("strip", (10, 0.4, 50), (0, 44.6, 30 + dz), pcbw, fr)
    for i in range(3):
        box(f"led{i}", (5, 1.6, 5), (0, 43.6, 30 + dz + (i - 1) * 16.7), ledm, fr)
    d = box("x_diffuser", (11.6, 0.8, 54), (0, 39.75, 32.5 + 2*dz), diffm, fr)
    led(1.2)
    t = empty("t_x", (2.0, -0.04, 0.015))
    XAZ=float(os.environ.get("XAZ","35")); XH=float(os.environ.get("XH","-0.05"))
    cam("cam_x", t, orbit(t.location, XAZ, 0.36, XH), lens=50, fstop=16)
    area("x_key", (1.5, -0.6, 0.5), 0.8, 14, t, (1.0, 0.95, 0.9))
    area("x_fill", (2.6, -0.3, 0.2), 1.0, 3, t, (0.85, 0.9, 1.0))
    area("x_rim", (2.2, 0.5, 0.5), 0.8, 8, t)
    area("x_top", (2.0, -0.1, 0.9), 0.8, 3, t)
else:
    raise SystemExit("unknown shot")

scn.render.resolution_x, scn.render.resolution_y = RES
scn.render.resolution_percentage = 100
scn.cycles.samples = SAMPLES
scn.render.threads = 8
scn.render.image_settings.file_format = 'PNG'
scn.render.filepath = f"{OUT}/{SHOT}.png"
bpy.ops.render.render(write_still=True)
print("RENDER_DONE", SHOT, RES, SAMPLES)
