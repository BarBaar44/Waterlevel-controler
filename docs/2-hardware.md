# 2. Hardware

Every part outside the carrier board, what it does, and the details that
matter when you buy or fit it. The carrier board's own parts are in
[3-carrier-board.md](3-carrier-board.md).

Prices and shops change; where a shop is named it is simply where this build
was sourced (the Netherlands). AliExpress parts were bought through
nl.aliexpress.com.

---

## Overview

```mermaid
flowchart LR
    PSU[24 V DC 8 A<br/>power brick] -->|barrel plug| BOARD
    subgraph BOX [Printed enclosure]
      BOARD[Carrier board<br/>ESP32 + RS-485 + relays + fuses]
    end
    BOARD <-->|RS-485, addr 1| P1[Upper probe]
    BOARD <-->|RS-485, addr 2| P2[Lower probe]
    FLOW[Flow sensor] -->|pulses| BOARD
    FLOAT[Float switch] -->|relay coil supply| BOARD
    BOARD -->|OPEN / CLOSE / COM| VALVE[Motorised<br/>ball valve]
    BOARD -->|OPEN / COM| SOL[Backup<br/>solenoid]
    BOARD -.-|WiFi| HA[Home Assistant]
```

---

## Electronics

| Part | Specification | Notes |
|---|---|---|
| ESP32 DevKit | ESP-WROOM-32, 30 pin, header rows 25.4 mm apart | Must be **WROOM**, not WROVER: WROVER reserves GPIO16/17 for PSRAM, and those carry Modbus here. The shield marking tells them apart |
| Carrier board | Custom, revision G, 130 × 80 mm | See [3-carrier-board.md](3-carrier-board.md) |
| Power supply | 24 V DC, 8 A, brick with fixed cable, 5.5 × 2.1 mm barrel plug, **centre positive** | The only supply. A fill draws about 1 A, between fills about 0.15 A. Check polarity before first plug in: the buck module does not survive 24 V reversed |

## Level probes (2×)

**QDY30A-B hydrostatic level transmitter**, 0 to 1 m range, RS-485 Modbus RTU,
24 V DC supply. A hydrostatic probe measures the pressure of the water column
above its diaphragm, so the height of the diaphragm is its zero point.

| Item | Value |
|---|---|
| Supply | 24 V DC (12 V is not enough for reliable communication) |
| Bus | RS-485, 9600 baud, 8N1 |
| Wires | **red** V+, **green** V−, **blue** A, **yellow** B. Check the label on your own unit |
| Cable | 7 mm outer diameter, with a vent capillary inside (see mounting) |
| Addresses on this build | **1 = upper chamber, 2 = lower chamber** |

| Register | Meaning |
|---|---|
| `0x0000` | Modbus address, writable |
| `0x0002` | Unit: 16 = m, **17 = cm**, 18 = mm |
| `0x0003` | Decimal places: **1** |
| `0x0004` | Level, signed 16 bit. With unit cm and 1 decimal: divide by 10 |
| `0x000F` | Write 0 to save settings permanently |

> **Do not assume a new probe is on address 1.** Both probes for this build
> arrived on address 2. Set the addresses one probe at a time, before both go
> on the bus. See [9-troubleshooting.md](9-troubleshooting.md#changing-a-probe-address).

## Flow sensor

**YF-B1-S**, stainless housing, hall effect turbine, male G½ both ends.

| Item | Value |
|---|---|
| Supply | 5 V (2 mA). Listed 3.5 to 24 V |
| Wires | **red** +, **black** GND, **yellow** signal |
| Output | Internal pull-up: idles at 5 V, pulses towards 0 V. The board divides it to 3.3 V |
| Pulse rate | f (Hz) = 18 × Q (L/min) − 3, ±3 % from 2 to 6 L/min |
| Pulses per litre | 1080 − 180/Q gives about 990 at 2 L/min. The author's unit calibrated installed at **935 at 2.1 L/min** (about 1073 at 5.75 L/min). Calibrate yours ([8-commissioning.md](8-commissioning.md)) |
| Direction | Arrow on the body, with the flow |
| Rating | Built for mains pressure, which it holds permanently in this design |

The rotor and inner housing are plastic; only the outside is stainless.

## Float switch

Stainless float switch, **M10 × 1.5** thread, 2 wire, **normally closed**
(closed while dry, opens when the float lifts), **75 mm stem**. Contact rating
about 1.2 A; it carries the two relay coils, about 144 mA.

The stem length sets the trip height under the lid. Choose it so the float
trips **above** the normal fill target and **below** the chamber rim. On this
build it trips about 2 cm below the rim.

## Motorised ball valve

| Item | Value |
|---|---|
| Actuator | ACARPS, DC 12 to 24 V, 6 W, **8 Nm**, IP54, run at 24 V |
| Travel | 15 s on the label; about 11 s measured, both directions |
| Wires | **BL blue** = open, **BR brown** = close, **SR yellow/green** = common |
| Current | About 0.03 A while moving, 0 A at the end stops (internal limit switches) |
| Body | 304 stainless, ½", **female G½** both ends. The body swaps between actuators with a screwdriver |
| Behaviour | No spring return: it stays where it was last driven. Holding 24 V on CLOSE at rest is safe |

## Backup solenoid valve

| Item | Value |
|---|---|
| Fitted part | AliExpress "2W" series, model 2W-160-15, stainless, ½" (DN15) |
| Function | **Normally closed**, 24 V **DC** coil |
| Pressure | 0 to 1.0 MPa (0 to 10 bar) |
| Seal | NBR |
| Ports | Female G½ both ends, arrow with the flow |
| Coil | 34 Ω, about 0.7 A, about 17 W while open |
| Plug | DIN plug with a built-in indicator LED: **polarity matters** |
| Mounting | Horizontal pipe run, **coil pointing straight up** (manufacturer's requirement) |

**Requirements if you choose a different solenoid:** normally closed, 24 V DC
coil drawing under 1.1 A, stainless body, EPDM or NBR seal, G½, and it **must
open at 0 bar** (direct or semi direct acting), because the restrictor after
it leaves almost no pressure difference across it while filling.

> The fitted unit has stuck closed under mains pressure on a few occasions
> while clicking normally without pressure; cleaning restored it. If yours
> does the same, the firmware's "no flow" abort catches it within 25 s, and a
> semi direct type (for example JP Fluid Control ST-SA012S080E-024DC) is the
> alternative.

## Water side

| Part | Specification | Notes |
|---|---|---|
| Manual shutoff | Ball valve, male G½ both ends | First in the run, for maintenance |
| Flow restrictor | Adjustable needle valve, **90° body**, female G½ one side, male G½ the other | Last before the lid, turns the run down. Set to about 2 L/min. Keep its screw reachable |
| Pipe | Uponor 16 × 2 multilayer (MLCP) | A short piece between every component; no component screws into the next |
| Fittings | Sanivesk multilayer compression (*meerlagen knel*), 16 mm × ½", KIWA certified (Gamma) | 4 female (onto male ends) + 5 male (into female ports), plus 1 female if the supply side is also MLCP |
| Thread sealant | Loctite 55 sealing cord | On every thread. No gaskets |
| Bending spring | Outer spring for 16 mm MLCP | Only if the run needs a bend |

See [5-plumbing.md](5-plumbing.md) for the run, spacing and sealing.

## Berkey mounting parts

| Part | Qty | Where |
|---|---|---|
| Replacement lid, 22 cm stainless pot cover | 1 | Upper chamber. Drilled with four holes, so keep the original lid untouched |
| Cable gland **M16 × 1.5**, 304 stainless, EPDM insert, clamps a 7 mm cable | 2 | Lid: upper probe and lower probe cable |
| EPDM washer M16 × 30 × 3 mm | 4 | One either side of each lid gland |
| Cable gland **M12 × 1.5**, 304 stainless, cable 4 to 8 mm | 1 | Lower probe, in a spare filter element hole in the upper chamber's floor |
| EPDM O-ring OD 16 × 2 mm, EPDM flat washer M12 × 20 × 1.5 | 1 each | Seal and spacer for that M12 gland |
| EPDM washer M10 × 16 × **1.5** mm | 2 | Float switch, either side of the lid |

> Measure the spare element hole in your own chamber floor before buying.
> On this Berkey it is 13.5 mm, which takes an M12 gland but not an M16.

## Enclosure and cabling

| Part | Qty | Notes |
|---|---|---|
| Printed enclosure | 1 | ABS (PETG also fine). See [6-enclosure.md](6-enclosure.md) |
| Cable gland M16 × 1.5, nylon, metric, clamps 4 to 8 mm | 3 | Enclosure: both probes, valve plus solenoid |
| Cable gland M12 × 1.5, nylon, metric, clamps 3 to 6.5 mm | 2 | Enclosure: flow sensor, float switch |
| Wire ferrules, incl. **twin ferrules** | kit | On every wire end in a screw terminal. Twin ferrules for the shared OPEN and COM wires at J9 |
| 3 core cable | as needed | Ball valve to the box |
| 2 core cable | as needed | Solenoid to the box, and extension for the float switch |
| 3 core cable | as needed | Extension for the flow sensor (its JST SM plug can stay) |
| Heatshrink | | All cable joints soldered and sealed, above the lid, never inside a chamber |

Glands must be **metric**. PG glands look almost the same and do not fit.

## Tools worth having

Multimeter (diode and continuity modes), soldering iron with a fine tip, flux,
desoldering braid, step drill (a twist bit tears thin stainless), pipe cutter
and calibrating tool for MLCP, two spanners, a kitchen scale and a bucket for
calibration.
