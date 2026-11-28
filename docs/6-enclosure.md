# 6. Enclosure

A screwless, snap fit printed box that holds only the carrier board. Source is
parametric OpenSCAD: [`hardware/enclosure/BerkeyEnclosure.scad`](../hardware/enclosure/BerkeyEnclosure.scad).

---

## Design

| Item | Value |
|---|---|
| Outside, lid on | 136.5 × 99 × 27.7 mm |
| Walls and lid | 2.0 mm; floor 1.6 mm |
| Gap board to wall | left 2.0, right 0.5 (barrel jack side), bottom 2.0, cable side 13 mm (room for ferrules) |
| Lid | Sits flush in a rebate. Four snap arms click into windows in the walls |
| Opening | Push each hook in through its window with a small flat screwdriver |
| Board support | 3 mm standoffs with pegs through the board's mounting holes; columns in the lid press the board down. No screws, no inserts |
| Ventilation | Tilted slots in the walls, none in the lid |
| Labels | Engraved in the lid: PROBE 1, PROBE 2, FLOW, FLOAT, VALVE+SOL, 24V, "Berkey Water Filler" |
| Mounting | Double sided tape to a cupboard side; no holes or ears |

**Top wall (cable side)**, centre positions along the board:

| Gland | Board X | Hole | Terminal |
|---|---|---|---|
| PROBE 1 | 19.7 mm | 16.3 (M16) | J2 |
| PROBE 2 | 43.0 mm | 16.3 (M16) | J3 |
| FLOW | 63.5 mm | 12.3 (M12) | J4 |
| FLOAT | 82.0 mm | 12.3 (M12) | J5 |
| VALVE+SOL | 111.0 mm | 16.3 (M16) | J9 |

Holes start 4.5 mm above the inside floor. Fit the M16 gland nuts with a flat
side facing the lid; the clearance there is under half a millimetre.

**Right wall:** a plain 11.5 mm hole, centre 6.5 mm above the board, for a
right angled barrel plug straight into DC2.

## Printing

| Material | Use |
|---|---|
| **ABS** | Final print (used here) |
| PETG | Also fine; the snap arms flex about 2.5 % |
| ASA | Possible, but the arms are at its limit |
| PLA | Fit tests only |

Print the base upright and the lid top face down (arms and columns pointing
up), no supports. Use 3 wall loops so the walls print solid.

## Building the print files

```sh
cd hardware/enclosure
openscad -D 'PART="base"'      -o Berkey_base.stl      BerkeyEnclosure.scad
openscad -D 'PART="lid_print"' -o Berkey_lid_print.stl BerkeyEnclosure.scad
```

Other values for `PART`: `assembly`, `exploded`, `lid`, `plate`, `board`.
Every dimension is a named parameter at the top of the file. OpenSCAD 2021.01
or newer.

**Collision check** (base, lid, flexed snap arms, gland nuts and a model of
the board):

```sh
pip install trimesh manifold3d
python check_enclosure.py BerkeyEnclosure.scad
```

The board model uses estimates for some part heights. The known tight spots
are the gland nuts next to each other; measure your own nuts.

## Check against your parts before printing

1. **Gland nuts:** across flats and across corners. M16 nut flats over 22.9 mm
   hit the lid.
2. **Under the board:** the longest trimmed lead and the buck module's standoff
   screws must stay under 3 mm.
3. **Pegs:** the board must drop onto them without force.
4. **Tallest parts:** nothing over 19.5 mm above the board (the ESP32 is 16.5).
5. **Barrel plug:** the collar goes through 11.5 mm and seats fully.
6. **Slicer preview:** pegs, columns and arms present, no supports added.
