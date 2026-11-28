# Enclosure: Berkey fill controller

Printed box for the rev G carrier board (130 × 80 mm). State as of
**7 Nov 2026**: snap fit box printed once and fits well, but felt a bit
fragile, so walls and lid went from 1.6 to 2.0. The VALVE+SOL hole is now
M16 like the probe holes. Next: reprint.

Source: `claude/BerkeyEnclosure.scad` (OpenSCAD 2021.01 or newer).
Collision check: `claude/check_enclosure.py`. The FreeCAD macro
(`claude/BerkeyEnclosure.FCMacro`) and `claude/build_enclosure.py` are
**retired**; kept for history only.
Board positions come from `claude/NETLIST.md` section 3. **This file
overrides the "Enclosure link" note in NETLIST.md section 3.**

---

## 1. Current design

| Item | Value |
|---|---|
| Outside, lid on | **136.5 × 99 × 27.7 mm** (footprint kept from print 2) |
| Wall, lid | **2.0 mm** (1.6 felt fragile on the 4 Nov print). 2.0 is the most this footprint takes: thicker pushes the left arms into the lid columns |
| Floor | 1.6 mm |
| Outer corner radius | 2.5 mm |
| Gap board to inner wall | left 2.0, right 0.5 (DC2 face), bottom 2.0, **cable side 13** |
| Lid | flush in a rebate at the rim: 0.8 wide, 2.0 deep (lid thickness), 0.15 fit clearance. Rim beside the lid 1.2 |
| Snap fit | 4 arms from the lid, 5 wide, 1.2 thick, 8 long, 0.9 hook with a 1.8 lead in ramp. Hooks click into windows through the wall. **Release: push the hook in through its window with a small screwdriver** |
| Arm positions | left wall level with the two left holes (board Y 4 and 76); bottom wall and cable wall next to the right holes (board X 126). Right gap is only 0.5, so no arms on the right wall |
| Board support | 3 mm standoffs (6 mm OD) with 2.6 mm pegs through the 3.0 mm holes. Lid columns (6 mm OD) press the board down at each hole, 0.2 mm preload, recess for the peg tip |
| Inside height | ESP32 (16.5 above the board) plus 3 mm air. The extra 1 mm keeps the M16 gland nuts clear of the lid |
| Mounting | taped to the cupboard side, no holes |
| Vents | tilted slots (55°), 1.2 mm high (blind in the wall). Bottom wall low, left and right walls high. Left slot at Y 72 moved to Y 44, clear of an arm window |

### Cable side (top wall), positions unchanged

| Gland | Board X | Hole | Terminal |
|---|---|---|---|
| PROBE 1 | 19.7 | 16.3 (M16) | J2 |
| PROBE 2 | 43.0 | 16.3 (M16) | J3 |
| FLOW | 63.5 | 12.3 (M12) | J4 |
| FLOAT | 82.0 | 12.3 (M12) | J5 |
| VALVE+SOL | 111.0 | **16.3 (M16)**, since 7 Nov | J9, valve and backup solenoid in one cable |

Lowest point of every hole 4.5 mm above the inside floor. Round holes,
no slots: a gland needs a full ring for its nut. All three M16 nuts must
sit with **flats top and bottom** (0.45 mm to the lid).

### Power

DC2 through a plain 11.5 mm hole in the right wall, centre 6.5 mm above
the board. Right-angled plug kept. The plug seated through the 2.5 wall of
print 2, so 2.0 leaves more reach. DC2's face is flush with the board edge, so
the board drops straight in past the hole.

### Labels

Engraved 0.5 mm into the lid, Liberation Sans Bold: PROBE 1, PROBE 2,
FLOW, FLOAT, VALVE+SOL above the glands and 24V beside DC2 (2.6 mm),
**"Berkey Water Filler"** centred (7 mm).

### Materials and printing

| Material | Use |
|---|---|
| **ABS** | **final print (chosen 8 Nov, instead of PETG)** |
| PETG | fine too. Arm strain about 2.5 % |
| ASA | possible, but 2.5 % strain is at its limit; arms may crack |
| PLA | fit test only |

Base upright, lid top face down (arms and columns up), no supports. The
hook catch is a 1 mm flat overhang in print orientation; it bridges.

---

## 2. Building and checking

```
openscad -D 'PART="base"' -o Berkey_base.stl BerkeyEnclosure.scad
openscad -D 'PART="lid_print"' -o Berkey_lid_print.stl BerkeyEnclosure.scad
pip install trimesh manifold3d
python check_enclosure.py BerkeyEnclosure.scad
```

Part selector `PART`: assembly, exploded, base, lid, lid_print, plate,
board. All dimensions are named parameters at the top of the file.

The check renders base, lid (preload 0), the board model, the arms in
their flexed state, columns grown by 0.5 mm and the gland nuts, and
reports every overlap.

**Result 7 Nov 2026 (2.0 walls and lid, M16 at J9):** base, lid, columns and flexed arms clear every
board part and each other; the new M16 nut at J9 clears the FLOAT nut and
the cable side snap arm. Only remaining clashes are **gland nut to
gland nut**, with **estimated** nut sizes (M16 22 AF, M12 16 AF):
PROBE 1 to PROBE 2 (2.1 mm) and PROBE 2 to FLOW (0.2 mm). A 22 AF M16 nut
would not have cleared the lid on print 2 either, so the real nuts are
probably smaller. Measure them (section 5).

### Board model estimates

Stand-in boxes in `BOARD_PARTS`. Measured: ESP32 height 16.5, LM2596 14,
DC2 hole centre 6.5, board holes 3.0. **Estimated:** ESP32 footprint
(X 8.5 to 36.9, Y 0 to 52), DC2 body 11 high, terminals 10, relays 15.5,
C4 13 at X 54 to 62, TP1 and SB2 8.5, leads under the board 2.5.

---

## 3. History

| Date | Change | Why |
|---|---|---|
| 27 Sep | Custom FreeCAD enclosure decided | |
| 3 Oct | First macro: glands, DC2 tube, corner screw bosses | |
| 27 Oct | Tilted vent slots | ~2 W to shed |
| 30 Oct | Board measured: DC2 6.5, LM2596 14, ESP32 16.5, holes 3.0 | |
| 30 Oct | **First test print.** Tube removed, board 0.5 from the right wall | Right-angled PSU plug |
| 30 Oct | Made tight, snap tabs, glands at 4.5, labels on the lid, taped | First print far too big |
| 31 Oct | Print files built without FreeCAD | FreeCAD issue 32078 |
| 31 Oct | **Second test print, good fit.** Cable side 8 to 13 | Ferrules |
| 3 Nov | **Snap fit redesign in OpenSCAD.** 1.6 shell, R2.5, flush lid in rebate, 4 arms into windows, pegs plus lid columns (inserts gone), standoffs 5 to 3, labels 2.6 Liberation Sans Bold, vents 1.2. Footprint kept, height 30.1 to 27.3 | Screwless, no inserts, smaller |
| 4 Nov | **Snap fit box printed**, fits well. Walls and lid 1.6 to 2.0, height 27.7 | Felt a bit fragile |
| 7 Nov | VALVE+SOL hole M12 to M16 (16.3) | Bb's request, same size as the probe holes |

---

## 4. Open

| Item | Notes |
|---|---|
| Reprint | ABS with 2.0 walls and lid, M16 at J9. Slicer: 3 wall loops so the walls print solid |

---

## 5. Check against the real parts before printing

1. **Gland nuts:** across flats and across corners of the M16 and M12
   nuts. If the M16 across corners is over 23.1 mm, move PROBE 1 left
   (17.4 gives room). The J9 M16 nut has about 1.8 mm spare towards the
   cable side snap arm. M16 nut flats must fit under the lid: flats over
   22.9 mm hit it.
2. **Under the board:** longest trimmed lead and the LM2596 standoff
   screw heads. Must be under 3 mm (standoff height), or trim or raise
   `STANDOFF_H`.
3. **Pegs:** 2.6 in the 3.0 holes; check the board drops on without
   force. Holes reamed to 3.2 need no change.
4. **ESP32 outline** near the bottom left hole: body must be at least
   1.5 mm from board X 7 (column edge). Measure where the DevKit edge sits.
5. **DC2 body height** and the plug: plug collar through 11.5 mm and
   seats fully through the 2.0 wall.
6. **Tallest parts** under the lid: anything over 19.5 mm above the board
   touches it (ESP32 16.5 measured; C4, relays, terminals estimated).
7. **Arm windows:** a 2 to 2.5 mm flat screwdriver fits the 5.6 × 2.6 mm
   window.
8. **Slice preview in Bambu Studio:** pegs, columns and arms present, hook
   catch bridged, no supports added.
