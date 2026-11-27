# Build the Berkey enclosure print files WITHOUT FreeCAD (30/31 Oct 2026).
# Runs BerkeyEnclosure.FCMacro unchanged on CadQuery (same OCCT kernel) via
# small stand-in FreeCAD and Part modules, then exports base and lid in
# print orientation as STL, STEP and 3MF.
#   pip install cadquery
#   python build_enclosure.py BerkeyEnclosure.FCMacro
# Needs a TrueType font from the macro's FONT_FILES list.
import os, sys, tempfile
MACRO = sys.argv[1] if len(sys.argv) > 1 else "BerkeyEnclosure.FCMacro"
_shim = tempfile.mkdtemp()
open(os.path.join(_shim, "FreeCAD.py"), "w").write('import cadquery as cq\nGuiUp = False\nVector = cq.Vector\nclass _C:\n    def PrintWarning(self, m): print("WARN", m, end="")\n    def PrintMessage(self, m): print(m, end="")\nConsole = _C()\nActiveDocument = None\ndef getResourceDir():\n    raise RuntimeError("no FreeCAD here")\n')
open(os.path.join(_shim, "Part.py"), "w").write('import cadquery as cq\n\nclass _BB:\n    def __init__(s, b):\n        s.XMin, s.XMax, s.XLength = b.xmin, b.xmax, b.xlen\n\nclass S:\n    def __init__(s, shape): s.s = shape\n    def fuse(s, o): return S(s.s.fuse(o.s))\n    def cut(s, o): return S(s.s.cut(o.s))\n    def common(s, o): return S(s.s.intersect(o.s))\n    def rotate(s, c, axis, deg):\n        s.s = s.s.rotate(cq.Vector(c), cq.Vector(c) + cq.Vector(axis), deg)\n    def translate(s, v): s.s = s.s.translate(cq.Vector(v))\n    def removeSplitter(s): return S(s.s.clean())\n    def copy(s): return S(s.s.copy())\n    def extrude(s, v):\n        faces = s.s.Faces()\n        sol = [cq.Solid.extrudeLinear(f, cq.Vector(v)) for f in faces]\n        return S(sol[0] if len(sol) == 1 else cq.Compound.makeCompound(sol))\n    @property\n    def BoundBox(s): return _BB(s.s.BoundingBox())\n    @property\n    def Faces(s): return s.s.Faces()\n\ndef makeBox(w, d, h, p):\n    return S(cq.Solid.makeBox(w, d, h, cq.Vector(p)))\ndef makeCylinder(r, h, p, d):\n    return S(cq.Solid.makeCylinder(r, h, cq.Vector(p), cq.Vector(d)))\ndef makeCone(r1, r2, h, p, d):\n    return S(cq.Solid.makeCone(r1, r2, h, cq.Vector(p), cq.Vector(d)))\ndef makePolygon(pts):\n    pts = [cq.Vector(p) for p in pts]\n    if (pts[0] - pts[-1]).Length < 1e-9:\n        pts = pts[:-1]\n    return cq.Wire.makePolygon(pts, close=True)\ndef Face(w, *a):\n    return S(cq.Face.makeFromWires(w))\ndef makeCompound(lst):\n    return S(cq.Compound.makeCompound([x.s if isinstance(x, S) else x for x in lst]))\n')
sys.path.insert(0, _shim)
import sys
import cadquery as cq
import Part

src = open(MACRO).read()
src = src.replace('if __name__ == "__main__" or App.GuiUp:\n    main()', '')
g = {'__name__': 'macro'}
exec(src, g)

def text_solid(text, font, size=None):
    size = size or g['LABEL_H']
    t = cq.Compound.makeText(text, size, g['LABEL_DEPTH'] + 0.5,
                             fontPath=font, halign='center', valign='bottom')
    bb = t.BoundingBox()
    t = t.translate(cq.Vector(-(bb.xmin + bb.xmax) / 2, -bb.ymin, 0))
    return Part.S(t), bb.xlen
g['_text_solid'] = text_solid

g['run_checks']()
base = g['build_base']().s
lid = g['build_lid']().s
print("base valid", base.isValid(), "vol %.0f" % base.Volume())
print("lid  valid", lid.isValid(), "vol %.0f" % lid.Volume())
bb = base.BoundingBox(); print("base bbox %.1f %.1f %.1f" % (bb.xlen, bb.ylen, bb.zlen))
bb = lid.BoundingBox(); print("lid  bbox %.1f %.1f %.1f" % (bb.xlen, bb.ylen, bb.zlen))

# Print orientation: base floor down; lid flipped, top face on the bed,
# tabs pointing up. Both start at z 0.
lidp = lid.rotate(cq.Vector(0, 0, 0), cq.Vector(1, 0, 0), 180)
lb = lidp.BoundingBox()
lidp = lidp.translate(cq.Vector(-lb.xmin, -lb.ymin, -lb.zmin))
bb = base.BoundingBox()
basep = base.translate(cq.Vector(-bb.xmin, -bb.ymin, -bb.zmin))

for name, shp in (("Berkey_base", basep), ("Berkey_lid", lidp)):
    cq.exporters.export(shp, "%s.stl" % name, tolerance=0.02, angularTolerance=0.1)
    cq.exporters.export(shp, "%s.step" % name)
    cq.exporters.export(shp, "%s.3mf" % name, tolerance=0.02, angularTolerance=0.1)
print("exported")
