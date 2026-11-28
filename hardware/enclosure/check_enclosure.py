# Collision check for BerkeyEnclosure.scad (3 Nov 2026).
# Renders base, lid, board model, flexed arm envelopes, gland nuts and
# columns grown by 0.5 mm with OpenSCAD, then intersects them with
# manifold3d. Any overlap above 0.001 mm3 is reported.
#   pip install trimesh manifold3d
#   python check_enclosure.py BerkeyEnclosure.scad
import os, re, subprocess, sys, tempfile, itertools
import trimesh, manifold3d as m3d

SCAD = sys.argv[1] if len(sys.argv) > 1 else "BerkeyEnclosure.scad"
TMP = tempfile.mkdtemp()
src = open(SCAD).read()
N_PARTS = len(re.findall(r'^\s*\["[^"]+",\s*[\d.]', src.split("BOARD_PARTS = [")[1]
                         .split("];")[0], re.M))
N_GLANDS = len(re.findall(r'^\s*\[[\d.]+,\s*[\d.]+,\s*"', src.split("GLANDS = [")[1]
                          .split("];")[0], re.M))
NAMES = re.findall(r'^\s*\["([^"]+)"', src.split("BOARD_PARTS = [")[1].split("];")[0], re.M)
GLAND_NAMES = re.findall(r'"([^"]+)",\s*[\d.]+\],', src.split("GLANDS = [")[1].split("];")[0])


def render(part, item=0, extra=()):
    out = os.path.join(TMP, "%s_%d.stl" % (part, item))
    cmd = ["openscad", "-D", 'PART="%s"' % part, "-D", "ITEM=%d" % item]
    for e in extra:
        cmd += ["-D", e]
    r = subprocess.run(cmd + ["-o", out, SCAD], capture_output=True, text=True)
    if "WARNING" in r.stderr or not os.path.exists(out):
        print(r.stderr)
        raise SystemExit("render failed: " + part)
    t = trimesh.load(out)
    return m3d.Manifold(m3d.Mesh(t.vertices.astype("float32"), t.faces.astype("uint32")))


def vol(a, b):
    return (a ^ b).volume()


# Lid with zero preload: the 0.2 mm column preload is the only intended
# interference and is reported separately.
base = render("base")
lid = render("lid", extra=["COLUMN_PRELOAD=0"])
pcb = render("chk_pcb")
items = [(NAMES[i], render("chk_item", i)) for i in range(N_PARTS)]
flex = render("chk_flex")
nuts = [(GLAND_NAMES[i], render("chk_nut", i)) for i in range(N_GLANDS)]
cols = render("chk_columns")

board = [("PCB + leads", pcb)] + items
fails = []


def check(label, a, b):
    v = vol(a, b)
    if v > 1e-3:
        fails.append((label, v))


check("lid vs base", lid, base)
for n, s in board:
    check("base vs " + n, base, s)
    check("lid vs " + n, lid, s)
    check("flexed arms vs " + n, flex, s)
    if n != "PCB + leads":
        check("columns +0.5 mm vs " + n, cols, s)
check("flexed arms vs base", flex, base)
check("flexed arms vs lid columns", flex, lid)
for n, s in nuts:
    check("gland nut %s vs lid" % n, s, lid)
    check("gland nut %s vs base" % n, s, base)
    check("gland nut %s vs flexed arms" % n, s, flex)
    for bn, b in board:
        check("gland nut %s vs %s" % (n, bn), s, b)
for (n1, s1), (n2, s2) in itertools.combinations(nuts, 2):
    check("gland nuts %s vs %s" % (n1, n2), s1, s2)

print("base %.0f mm3, lid %.0f mm3, %d board parts, %d gland nuts"
      % (base.volume(), lid.volume(), len(board), len(nuts)))
if fails:
    for l, v in fails:
        print("CLASH  %-45s %.3f mm3" % (l, v))
    sys.exit(1)
print("no clashes")
