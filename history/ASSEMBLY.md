# Rev G board: assembly record and next session

**Start here for the current state.** If anything in HANDOVER, BOM or NETLIST
disagrees with this file, this file wins.

## State, 27 Nov 2026

**Installed and wet, automatic filling still off.** Plumbing done
(22 Nov), both probes, the float switch, the ball valve and the backup
solenoid connected in the final install. First wet fill 23 Nov: the
float cut it off at upper 17.6 cm, about 2 cm below the rim. Running
with 2 filter elements (3 later).

**Backup solenoid (2W-160-15) is unreliable under mains pressure.** It
clicks with no pressure, opens briefly on the pipe, then stays shut with
23 V on its coil. Cleaning helped for a few runs only. Refund requested.
Replacement not yet chosen; leading candidate JP Fluid Control
ST-SA012S080E-024DC (stainless, EPDM, semi-direct). Testing continues
with the current one meanwhile.

**Next: see "Next session, in order" below.**

## Wet test record, 22 and 23 Nov

| Item | Result |
|---|---|
| Probes in the final install | Both answer, readings plausible |
| First wet fill | Filled the upper chamber; float cutout stopped it, about 2 cm below the rim. Float height is right |
| Upper at float trip | **17.6 cm** |
| Lower overflow | **19.0 cm** (overflowed once on purpose, no view into the lower chamber) |
| Lower empty | **−0.4 cm** |
| Config | `lower_full_cm` 18.0, `upper_full_cm` 17.0, `fill_below_cm` 3.0, `safety_margin_cm` 3.5 |
| Backup solenoid | Fails under pressure (above) |

## State, 29 Oct 2026, evening (history)

**Board 1 dry bench work complete.** Flashed (OTA, ESP-IDF), relays,
float cutout, Modbus with both probes, flow sensor, backup solenoid and
ball valve on J9, all firmware aborts and a 5 minute hold all pass.
Board 2: parts in hand, not assembled.

Plumbing and the first wet tests followed on 22 and 23 Nov (above).

## Test record

### Power-up, 25 and 26 Oct

| Test | Result |
|---|---|
| Bare board, rails to GND | No shorts |
| RS‑485 bias (TP1) | A–B ≈110 Ω (R3 120 Ω, meter tolerance), A–3V3 700 Ω, B–GND 712 Ω |
| Q1, Q2 | Source beeps to GND, gate ≈10 kΩ, body diode 0.445 V |
| U2 THVD1406 | All 8 legs continuity checked, no bridges |
| D1 to D4 | 0.55 V forward each, orientation correct |
| 24 V after F2, F3, F1 | ≈24 V, nothing warm |
| K1 at rest | F3.2 → J9 CLOSE beeps, → J9 OPEN silent, → GND silent |
| Buck +5V at TP1 | **5.01 V** |
| ESP32 seated, +3.3V at TP1 | **3.28 V**, nothing warm |

### Bring-up, 27 and 28 Oct

| Step | Result |
|---|---|
| 1. Flash | **Pass, 27 Oct.** Over OTA (the ESP32 already ran ESPHome), J5 empty so the relays could not energise. ESP-IDF, OTA encrypted with the API key. Boot clean |
| 2. Relays | **Fault found 27 Oct, fixed, pass 28 Oct.** See "Fault: dry socket joints". All four switch combinations give the right voltages on J9; both relays stay off through a power cycle; pulling the J5 bridge drops both at once (CLOSE back to 24 V) and the firmware latches an abort |
| 3. Modbus | **Pass, 28 Oct.** Both probes answer: 7 byte replies, first byte about 14 ms and parse done 26 to 33 ms after the request, so no self-echo. One poll per probe every 5 s. Both 0.0 cm in air; "Allowed addition" 16.5 cm, correct. Probe 2 silent at first: a bare wire end not clamped in J3 |
| 4. Flow sensor | **Pass, 28 Oct.** Pulses counted on GPIO27 |
| 5a. Solenoid on J9 | **Pass, 28 Oct.** Opens (click, LED on) only with both relays on; shuts the moment K1 drops |
| 5b. Valve on J9, dry run | **Pass, 29 Oct.** See below |

### Dry run with valve and solenoid, 29 Oct

| Test | Result |
|---|---|
| Rest after power on | Valve drives closed, solenoid off, LED off |
| Open (enable K2, then open command K1) | Valve opens in **11 s**, solenoid clicks open, LED on |
| Close (open command off) | Valve closes in **11 s**, solenoid drops |
| J5 bridge pulled while open (float simulation) | Both relays drop, solenoid shuts, valve closes, float tripped shown |
| Fill now, dry | `ABORT: no flow with valve open` at 26 s |
| Fill now, probe 1 pulled (probe_stale_ms 15000 temporarily) | `ABORT: upper probe stale` at 15 s; restored to 60000 |
| Fill now with probes unplugged | Refused: probe data stale |
| DC2 pulled while open | Solenoid LED goes off (soft release as the supply bleeds down, no crisp click); valve stops mid travel. On power return no solenoid click (correct, OPEN unpowered at rest), valve drives closed |
| 5 minute hold, both relays on | **F2 and F3 cold**, solenoid coil warm, far from hot |

Current at DC2 not measured: the PSU is a brick with a barrel plug, so
it needs a 5.5 × 2.1 pigtail. Judged low priority (≈1 A on an 8 A
supply); the hold test covers the fuse question for F2 and F3.

Notes from these tests:

- A floating CLOSE or OPEN line reads **about 2 V** on the meter
  (10 MΩ input, no load on J9). Harmless; a load pulls it to 0
- With **J5 empty** the relays cannot energise (no coil supply) and the
  float reads tripped. That is the interlock, not a fault. Keep J5
  bridged for every bench test that needs the relays
- After a stop or abort the firmware switches "Valve open circuit
  enable" (K2) off by itself after `valve_travel_hold` (20 s). The
  solenoid and the valve's open drive need **both** switches on.
  Opening by hand: enable first, then open command
- Modbus with no probes: requests retry about once a second
  (500 ms wait, 600 ms turnaround); with probes, every 5 s
- **Bare wire ends in screw terminals fail.** Use ferrules on every
  field wire in the final install
- Fill now needs the HA helper `input_boolean.waterfilter_fill_permitted`
  (created 29 Oct) to be on; "Fill status" shows `waiting - nobody home`
  otherwise. Every refusal on a manual press logs `Refusing: <reason>`

### Fault: dry socket joints U1.8 and U1.9 (27 and 28 Oct)

Neither relay clicked. GPIO25 and GPIO26 put 3.3 V on the DevKit pins,
but 0 V reached R11 and R12. A bare board beeped D25 → R11 and
D26 → R12 end to end, and on board 1 the copper from the R11/R12 pads
through both vias to the U1 pads beeped too: the **U1.8 and U1.9 socket
pins were not soldered to their pads**. Fix: R11 and R12 removed (flux
and braid), both socket rows fluxed and reflowed, fresh solder on U1.9,
two new 680 Ω (C2907340) fitted. Checks after the fix, all passed:
R11/R12 about 680 Ω, D25/D26 beep to R11/R12, no short to GND, D27 to
R7, TX2 to U2 pin 4, RX2 to U2 pin 1.

**Lesson for board 2:** before first power, beep every used socket
pin from the DevKit pin to its first part: D25 → R11, D26 → R12,
D27 → R7, D33 → R8/R9, TX2 → U2 pin 4, RX2 → U2 pin 1, plus VIN, 3V3
and both GND pins.

## Changes from the original documents

| Item | Change | Why |
|---|---|---|
| **F3** | **C142747, 1.1 A hold** (same as F2), not C462518 500 mA | Backup solenoid coil measured **34 Ω** → ≈0.7 A, ≈17 W at 24 V. The two C462518 are spares |
| **F2 margin** | ≈0.9 A during a fill against 1.1 A hold | See "F2, watch this" below |
| **U3 buck** | Soldered directly on header pins with M3 standoffs, no socket | Bb's choice. Preset to 5.0 V first |
| **Assembly order** | Strictly small to big | Bb's preference |
| SB2 | Cap on 5 V (1 to 2) | As designed |
| R10 | Empty | As designed |
| R11, R12 | Replaced 28 Oct (same part, C2907340) | Removed to find the dry socket joints |

### F2, watch this

Load during a fill: solenoid ≈0.7 A + probes ≈0.1 A + 5 V side ≈0.1 A
(through the buck, less at 24 V) ≈ 0.9 A. The 1.1 A hold is rated at
23 °C. PTC hold current drops with temperature, roughly 80 % of rating
at 50 °C, so in a closed box next to the buck and relays the real hold
is near 0.9 A. Coil current drops as it warms, which helps.

1. 5 minute hold on the bench, 29 Oct: **F2 cold**. Recheck once in
   the closed enclosure, where it runs warmer. Meter at DC2 if a
   barrel pigtail is at hand.
2. If it gets hot or trips: swap F2 for a 1.5 A hold 1812 part
   (check LCSC for one rated 30 V or more). Same footprint.
3. F3 carries only the solenoid and valve (≈0.73 A), same part, fine.
   Confirmed cold after a 5 minute hold, 29 Oct.

## J9 field wiring and colours (29 Oct)

| J9 | Solenoid (DIN insert) | Ball valve lead |
|---|---|---|
| COM (left) | blue (insert left, −) | yellow/green (SR) |
| CLOSE (middle) | n/a | brown (BR) |
| OPEN (right) | brown (insert right, +) | blue (BL) |

- Solenoid cores swapped at the insert on 29 Oct so brown is + (convention)
- The valve's factory colours clash with the solenoid's (valve blue is
  OPEN, valve brown is CLOSE) and yellow/green carries current as the
  common. Suggested for the final run: translate at a splice by the
  valve so the box sees **brown = OPEN, black = CLOSE, blue = COM** for
  both devices, and label the splice. Not decided yet
- COM and OPEN carry two wires each: twin ferrules

## Backup solenoid, findings

**22 Nov: fails under mains pressure, being replaced** (see State). The
"0 MPa" on the label did not hold up in practice. The notes below are
from the bench and still apply to the wiring of any replacement.

- Label: DC24V, operating pressure from **0 MPa** → read as direct
  acting
- Coil 34 Ω (sets F3, above)
- **Manual (Acarps, 28 Oct): horizontal pipe run, coil upright.** It
  also recommends an 80 to 100 mesh filter upstream; not fitted (Dutch
  tap water carries no sand), flush the new run instead. Keep it clear
  of splashing water. See `PLUMBING.md`
- **DIN plug polarity, found 28 Oct:** looking into the open insert as
  wired, the **right terminal is +** (to J9 OPEN), the **left is −** (to
  J9 COM). Earth unused. Found on the board: LED lit with the right
  terminal on 24 V. The bench test with 24 V through 1 kΩ never lit the
  LED, either way round; the reason is unknown and does not matter
- **Wiring mistake caught:** the + wire first went to J9 CLOSE. That
  energises the solenoid **at rest** and closes it during a fill, the
  opposite of its job. It belongs on **OPEN** (J9 right screw)
- Optional: 1N4007 across + and − inside the plug, band on +. D1 on the
  board already clamps the shared node
- Cable enters the enclosure through the right-wall M12 gland

## Firmware

`waterfilter.yaml`, **flashed 27 Oct, updated 29 Oct**, running on board 1:

1. PCB version: GPIO25/26 not inverted (MOSFETs, HIGH = relay on),
   no pull-up on GPIO33, no `flow_control_pin`
2. **ESP-IDF** (was Arduino). Globals `uint32_t`, not `uint32`
3. Shared packages from BarBaar44/ESPHome (`generic/wifi.yml`,
   `generic/generic_sensors.yml`). OTA encrypted with the API key
   (PR #75); `allow_plaintext_upload` to be removed once all devices
   are updated (reminder set for 4 Nov)
4. `device_name: berkey-fill` (max 15 characters: the fallback AP SSID
   is built from it), `device_key: !secret berkey-fill_key`,
   `name: waterfilter-controller` unchanged
5. Modbus: `reuse_previous_range: false` replaces `force_new_range`,
   `turnaround_time: 600ms` replaces `command_throttle`
6. Fleet schedule enabled (weekly). Consider disabling it for this
   device until it is commissioned
7. `enable_filling` stays off. Logger back to INFO after the Modbus test
8. **Fill timeout (29 Oct):** the fixed 7 min allowed ~14 L at 2 L/min,
   nearly twice the upper chamber. Now sized per fill:
   `allowed L / expected_flow_lpm × 60 × timeout_factor + valve_travel_s`
   (2.0 L/min, 1.3, 20 s), capped at `max_fill_seconds: 300`. Reaching
   it is a latched **abort**, not a normal stop. Set
   `expected_flow_lpm` to the measured rate after calibration

## Next session, in order

1. **Replace the backup solenoid** with a stainless 0 bar type (direct
   or semi-direct; the restrictor sits after it, so a pilot type will
   not stay open). Check its coil current against F3 (1.1 A), its flow
   arrow, and fit it coil upright
2. **Restrictor to about 2 L/min** with calibration mode (header of
   `waterfilter.yaml`): one run fully open for the unrestricted rate,
   then close step by step until "Calibration steady flow" reads 2.0
3. **K factor:** three 60 s runs into a bucket on a tared scale, average
   "Calibration pulses per litre". Set `pulses_per_litre` and
   `expected_flow_lpm`, reflash
4. **Re-time the valve** under pressure (dry: 11 s). Revisit
   `safety_margin_cm`, `no_flow_grace_ms`, `valve_travel_hold`
5. **Wet power loss:** pull DC2 mid fill, confirm the flow stops
6. **Current at DC2** during a fill (F2 margin, expect about 0.8 A)
7. Only then **`enable_filling` on**
8. Later: upper and lower mL per cm (the elements take space in the
   upper chamber), third filter element, `safety_margin_cm` towards 2.0
   once the new solenoid has proven itself, board 2 with the socket pin
   beep check before first power

## Tools on the bench

Velleman VTSS4N station, conical tip, about 330 °C (350 to 370 °C for
1812 pads and DC2 lugs). 60/40 rosin core 1.0 mm. NC‑559‑ASM no‑clean
flux. Desoldering braid. Extech EX330 meter (diode and continuity on
the Ω position, MODE cycles; at about 10 MΩ input it shows a few volts
on floating lines). Clean flux with 99 % isopropyl. Half-size
breadboard and Dupont jumpers for test rigs. PSU is a 24 V 8 A brick
with a 5.5 × 2.1 barrel plug (no screw terminals).
