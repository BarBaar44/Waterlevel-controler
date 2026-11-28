# 4. Field wiring

How every device connects to the carrier board. Board side pin numbers and
the circuit are in [3-carrier-board.md](3-carrier-board.md).

**Wire everything with the power supply unplugged. Plug in last.**

---

## Cable entry

All field cables enter through the top wall of the enclosure, each gland
straight above its terminal. Seen from the front, left to right:

| Gland | Size | Terminal | Cable |
|---|---|---|---|
| PROBE 1 | M16 | J2 | Upper probe, as supplied (7 mm) |
| PROBE 2 | M16 | J3 | Lower probe, as supplied (7 mm) |
| FLOW | M12 | J4 | Flow sensor, extended |
| FLOAT | M12 | J5 | Float switch, extended |
| VALVE+SOL | M16 | J9 | Ball valve and solenoid |

Power: the PSU's right angled barrel plug goes through a plain hole in the
right wall straight into DC2.

Every cable gets a **drip loop** below the box, so water running down a
cable drops off before it reaches a gland.

## Wire by wire

### J2, J3: level probes

| Terminal pin | Probe wire |
|---|---|
| 1 (24V) | red |
| 2 (GND) | green |
| 3 (A) | blue |
| 4 (B) | yellow |

Upper probe (address 1) in **J2**, lower probe (address 2) in **J3**. The
firmware addresses probes by Modbus address, not by terminal, so a swap does
not break anything, but keep them this way so the labels make sense. Label
both cables at both ends: the two probes look identical.

### J4: flow sensor

**The rev G silkscreen has SIG and GND swapped on J4.** Wire by this table,
not by the print:

| Screw as printed | Really | Sensor wire |
|---|---|---|
| VCC | pin 1, +5 V | red |
| SIG | pin 2, **GND** | black |
| GND | pin 3, **signal** | yellow |

Check before wiring, power off: the screw printed SIG beeps to TP1 GND.
Wired by the print, water flows but the flow sensor counts 0 pulses.

The sensor's own JST plug can stay; extend the cable on the board side of it.

### J5: float switch

Either wire in either pin: it is a plain contact. Extend the float's short
cable with a soldered, heatshrunk joint **above the lid**, never inside the
chamber.

With **nothing** in J5 the relays cannot switch on (no coil supply) and the
float reads as tripped. For bench tests without the float, put a short wire
bridge in J5.

### J9: ball valve and backup solenoid

Both devices share J9. OPEN and COM each take two wires: use **twin
ferrules**.

| J9 pin | Ball valve | Solenoid (DIN plug) |
|---|---|---|
| OPEN (right) | blue (BL) | **+** |
| CLOSE (middle) | brown (BR) | |
| COM (left) | yellow/green (SR) | **−** |

> **Mind the colours.** The valve's factory colours do not follow any
> convention: its **blue opens** and its **brown closes**, and its yellow/green
> wire is a current carrying common, not earth. In this build the solenoid
> cable is wired brown = + (OPEN) and blue = − (COM). Label both cables.

**Finding + on the solenoid plug.** The plug insert has a built-in LED, so
polarity matters. Wire it to J9 OPEN and COM, run a fill command with the
float bridged: if the solenoid clicks but the LED stays dark, swap the two
wires. On the unit used here, looking into the open insert, the right terminal
is + and the left is −. The earth terminal is not used.

**Never put the solenoid on CLOSE.** CLOSE is powered at rest, so the solenoid
would sit open while idle and shut during a fill, the exact opposite of its
job.

Optional: a 1N4007 across the solenoid coil inside its plug, band to +.
D1 on the board already clamps the same node.

## Ferrules and terminals

Put a ferrule on **every** stranded wire end that goes into a screw terminal.
A bare stranded end can look clamped and make no contact at all.

## Checks before power

1. Each probe: red to J2/J3 pin 1, yellow to pin 4.
2. Valve: brown on CLOSE. With the board unpowered, J9 CLOSE beeps to the
   F3 side of K1; OPEN does not.
3. Solenoid: on OPEN and COM, never on CLOSE.
4. Float in J5 (or a bridge for bench tests).
5. Polarity of the PSU: centre positive.
