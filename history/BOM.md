# Bill of materials — Berkey fill controller

Production build. Single 24 V rail. Everything electrical is on the
carrier board: ESP32, THVD1406 transceiver, buck module, **both relays
with their drivers, and the flyback diodes (G)**. The board sits alone
in a printed enclosure; cables only enter and leave.

Board parts sourced from LCSC, everything else via nl.aliexpress.com
unless noted.

Updated 2 Oct 2026: **PCB and LCSC parts ordered.** Revision G
(relays on the board). Updated 3 Oct 2026: water path reordered, spare
enclosure gland, four-hole lid. Updated 9 Oct 2026: backup solenoid
ordered. Updated 16 Oct 2026: rev G PCB, restrictor and solenoid
arrived; plumbing moved to `PLUMBING.md`. **Updated 26 Oct 2026: board 1
assembled and power tested. F3 fitted as the 1.1 A part (solenoid coil
34 Ω). Buck soldered directly, no socket.** Assembly record in
`claude/ASSEMBLY.md`. **Updated 4 Nov 2026: enclosure is now a screwless
snap fit print from `claude/BerkeyEnclosure.scad`, no inserts or screws;
details in `claude/ENCLOSURE.md`.** **Updated 27 Nov 2026: plumbed
with Sanivesk and Loctite 55 (no gaskets), installed and wet; backup
solenoid fails under pressure and is being replaced.** Changes recorded
at the bottom.

---

## Ordered 2 Oct 2026, JLCPCB + LCSC in one cart

**PCB arrived 16 Oct, LCSC parts in hand. Board 1 assembled 25 to
26 Oct.**

**In hand, so not ordered:** buck modules, 1N4007, ESP32 DevKit,
DC-005 barrel jacks, 3-pin 5.08 mm terminals (J4, J9), male header
strip (SB2, TP1), jumper caps, M3 screws.

### LCSC

Quantities cover **two populated boards** (decided 28 Sep). LCSC raises
some 0805 passives to its minimum (50 or 100).

| Part | LCSC | Order | For |
|---|---|---|---|
| THVD1406DR | C5215918 | 2 (3 optional) | U2. Third as a hand-soldering spare |
| Relay SRD-05VDC-SL-C | C35449 | 4 | K1, K2 |
| AO3400A | C20917 | 5 | Q1, Q2 |
| PTC 1206L010/60NRL, 100 mA | C18198325 | 2 | F1 |
| PTC 1812L110/33MR, 1.1 A | C142747 | 2 | F2. **Also F3 since 25 Oct**: board 1 used one for F2 and one for F3. **Board 2 needs two more** |
| PTC SMD1812P050TF/60, 500 mA | C462518 | 2 | ~~F3~~ **Spares.** Too small for the solenoid |
| Female header 1×15, 2.54 mm | C7499333 | 5 | U1, U4. (U3 socket no longer used, buck soldered directly) |
| Terminal WJ500V-5.08-04P | C42377749 | 4 | J2, J3 |
| Terminal WJ500V-5.08-02P | C8465 | 2 | J5 |
| 680 Ω 0805 | C2907340 | 10 | R1, R2, R11, R12 |
| 120 Ω 0805 | C2907224 | 5 | R3 |
| 10 kΩ 0805 | C101405 | 10 | R4, R5, R6, R8 |
| 20 kΩ 0805 | C2907240 | 5 | R7, R9 |
| 100 nF 0805 | C495959 | 10 | C1, C2, C3 |
| 470 µF 16 V, 8 mm | C106651 | 2 | C4 |

**Not needed after the flow sensor bench test (2 Oct):** 0 Ω C17477
(R6 link, only for a 3.3 V sensor) and 4.7 kΩ C17673 (R10, only for an
open-collector output). The sensor runs at 5 V with its own pull-up.

### JLCPCB

Carrier PCB rev G, 130 × 80 mm, 2 layer, 1.6 mm, lead-free HASL,
1 oz, order number at a specified location, flying probe test, qty 5.
**Arrived 16 Oct.**

### AliExpress (nl.aliexpress.com), ordered 28 Sep

| Part | Order | For |
|---|---|---|
| Cable gland M16 × 1.5, nylon, clamp 4 to 8 mm, metric, with locknut | 5-pack | Probes and J9 valve plus solenoid, 3 used. For strain relief; IP rating irrelevant, the box is away from water (28 Sep) |
| Cable gland M12 × 1.5, nylon, clamp 3 to 6.5 mm, metric, with locknut | 5-pack | Flow and float: 2 used |
| M3 heat-set inserts, M3 × L5 × OD4.2 | a pack | **Not used since 3 Nov**: the snap fit enclosure needs no inserts. Spares |
| M3 nylon or brass standoffs + screws | 2 | Buck module support, now under the **directly soldered** module |

---

## Already owned

| Part | Qty | Note |
|---|---|---|
| ESP32 DevKit, ESP-WROOM-32, 30-pin | 1 | **Row spacing measured: 25.4 mm. EN (pin 1) is at the antenna end** |
| QDY30A-B level probe, 0–1 m, RS-485 | 2 | 24 V. Addresses set: 1 = upper, 2 = lower |
| Valve motor | 1 | ACARPS, DC 12–24 V, 6 W, **15 s travel**, 8 Nm, IP54. Wires, **confirmed 28 Sep: BL blue opens, BR brown closes, SR yellow common, as labelled.** Stops by itself at both ends: **0.03 A max moving, 0.00 A stopped, 10 to 11 s travel** (28 Sep, bench, no water pressure). **This is the primary** |
| Valve motor, spare | 1 | 6 Nm, **12 V**, travel time unspecified. 12 V on a 24 V rail is disqualifying. Drawer spare only |
| Valve body, stainless | 1 | **Interchangeable with the brass body.** Female G½ both ends |
| Valve body, brass | 1 | Superseded by the stainless one |
| Manual ball valve, upstream shutoff | 1 | **Received. Male G½ both ends.** Outlet feeds the restrictor through MLCP pipe (see `PLUMBING.md`) |
| **Adjustable flow restrictor** | 1 | **Arrived 16 Oct. 90° body, female G½ both ends.** Forms the horizontal to vertical turn after the shutoff, directly before the flow sensor. Scratch test and flow arrow still to check |
| **Backup solenoid** | 1 | **Arrived 16 Oct.** Stainless NC, ½\", DC24V, NBR. Female G½ both ends. **Fitted in the first build.** Coil 34 Ω, direct acting. See "Backup solenoid" |
| 24 V DC 8 A PSU | 1 | **Brick with a fixed cable and barrel plug.** Plugs straight into DC2. **Plug fit and centre-positive polarity confirmed 28 Sep.** Its own short-circuit protection covers its cable; F2 on the board covers everything after DC2 |
| 2-channel relay module | 1 | Songle SRD-05VDC-SL-C. **Spare** now the board carries its own relays |
| MAX485 module (HW-97) | 1 | Keep. The working breadboard transceiver and the fallback |
| RS-485 module, MAX13487E, red | 5 | 5 V part. Not used in this design. Spares |
| 1N4007 | **4 per board, plus 1 for the solenoid plug** | **Confirmed in stock 28 Sep, plenty.** D1, D2 valve flyback and D3, D4 relay coil flyback on the board; one more across the solenoid coil inside its DIN plug |
| LM2596 buck module | 1 | **Confirmed in stock 28 Sep, plenty.** Soldered directly on board 1, preset to 5.0 V first |
| DC-005 barrel jacks, 3-pin 5.08 mm terminals, male header strip, jumper caps | — | **Confirmed in hand 2 Oct.** DC2, J4, J9, SB2, TP1 |
| Flow sensor YF-B1-S, stainless | 1 | **Arrived 1 Oct, bench tested 2 Oct.** 5 V, internal pull-up, about 990 pulses/L at 2 L/min (start value). ±3 % band 2 to 6 L/min. **Male G½ both ends, flat face.** Rated for line pressure; directly after the restrictor, permanently pressurised |
| Float switch, stainless, M10 × 1.5, NC | 2 | **Arrived 30 Sep.** One 45 mm stem, one 75 mm. Both pass the meter check. **Only one is fitted: the 75 mm** (lid arrived 10 Oct) |
| Stainless lid, 22 cm raised pot cover | 2 | **Arrived 10 Oct**, perfect fit. Once drilled, it is drilled |
| Cable glands, jumpers, nylon nuts, brass inserts | — | **Arrived 6 Oct** |
| Brass YF-B1 flow sensor | 1 | Bench part only |
| Heatshrink and hook-up wire | — | Enough for the float switch cable extension |

> **The lead question is closed by a screwdriver.** The valve body is
> interchangeable between the two motors on hand, and a stainless body is
> already owned. Fit the 8 Nm 24 V motor to the stainless body. Check stem
> engagement and mounting screws before assuming it drops on.

## Still to buy

| Part | Qty | Note |
|---|---|---|
| **Backup solenoid, replacement** | 1 | Stainless, NC, G½, 24 V DC, EPDM, **0 bar minimum (direct or semi-direct)**. Leading candidate JP Fluid Control ST-SA012S080E-024DC (Tameson). Coil current must fit F3 (1.1 A) |
| PTC 1812L110/33MR, C142747 | 2 | **For board 2** (F2 and F3), next LCSC order |
| PTC, 1812, **1.5 A hold**, 30 V or more | 1 or 2 | **Only if F2 runs hot or trips** during wet fills. Same footprint |
| EPDM flat gaskets ½" | | Not needed any more (Loctite 55). Buy on AliExpress if ever wanted |

---|---|---|
| **Plumbing fittings, 16 × 2 MLCP to G½** | 10× Sanivesk Schroefbus 16x2 × 1/2" (Gamma 205118), 7× G½ male × male nipple | **Sanivesk at Gamma since 20 Oct** (klima.pt RTM: 2 to 6 weeks). In-store checks in `PLUMBING.md`. RTM stays the fallback |
| EPDM flat gaskets ½\", drinking water | about 20 | One per joint plus spares. `PLUMBING.md` |
| Cable gland, M16 × 1.5, 304 stainless, EPDM | **3 needed, 2 ordered** | One for the lower chamber port in the upper chamber's base, two in the lid. **Order one more** (3 Oct) |
| EPDM washer, M16 × 30 × 3 mm | pack of 50 | Two per gland, **six total** |
| EPDM washer, M10 × 16 × 1.5 mm | pack of 50 | Two for the float switch. **Not the 3 mm** |
| Step drill | 1 | **Four holes** in thin stainless. A twist bit grabs and tears |
| PTC 1812L110/33MR, C142747 | 2 | **For board 2** (F2 and F3), next LCSC order |
| PTC, 1812, **1.5 A hold**, 30 V or more | 1 or 2 | **Only if F2 runs hot or trips** on the first wet fills. Same footprint. Pick the part on LCSC at that point |

---

## Carrier board, soldered parts

All LCSC. Reference designators match NETLIST.md revision G. **As
fitted on board 1.**

### Semiconductor

| Ref | Part | LCSC | Qty | Note |
|---|---|---|---|---|
| U2 | THVD1406DR, SOIC-8 | C5215918 | 2 | 3.0–5.5 V, auto-direction, 500 kbps. Buy a spare |
| **K1, K2** | Relay, Songle SRD-05VDC-SL-C | C35449 | 2 | **New in G.** 5 V coil, 10 A 30 V DC contacts. Same relay as on the module. Buy a spare |
| **Q1, Q2** | N-MOSFET, AO3400A, SOT-23 | C20917 | 4 | **New in G.** Coil drivers, fully on from a 3.3 V gate. Cheap, buy spares |
| D1 to D4 | 1N4007, DO-41 | owned | 4 | See Already owned. 0.55 V forward on the meter, board 1 |

Running U2 from 3.3 V is the entire point: it removes the level-shifting
divider and the `RO` pull-up. Do not power it from 5 V out of habit.

**Hand soldered** (board 1, 25 Oct). One SOIC-8 on an otherwise
through-hole board does not justify the JLCPCB assembly setup fee.
Flux, drag solder, then continuity on all eight legs.

**RE and SHDN are real pins and both go to `+3.3V`.** See NETLIST.md
section 1.

### Protection

| Ref | Part | LCSC | Qty | Note |
|---|---|---|---|---|
| **F2** | PTC resettable fuse, Littelfuse 1812L110/33MR | C142747 | 1 per board | **Main fuse**, right behind DC2. 1.1 A hold at 23 °C, 1.95 A trip, 33 V, 20 A max. **Carries ≈0.9 A during a fill** (solenoid 0.7, probes 0.1, 5 V side). Hold current derates when warm, roughly 80 % at 50 °C. **Measure at DC2 on the first wet fills**; 1.5 A hold part if it runs hot |
| F1 | PTC resettable fuse, LUTE 1206L010/60NRL | C18198325 | 1 per board | Datasheet confirmed: 100 mA hold, 250 mA trip, 60 V, 40 A interrupt, 1.6 Ω. Between `+24V` and `PROBE_24V` |
| **F3** | PTC resettable fuse, Littelfuse 1812L110/33MR | **C142747** | 1 per board | **Changed 25 Oct** from C462518 (500 mA). Between `+24V` and `RELAY_24V`, protects the relay contacts, valve and solenoid cables. Load ≈0.73 A while filling (solenoid 34 Ω + valve 0.03 A) |

### Connectors

| Ref | Part | LCSC | Qty | For |
|---|---|---|---|---|
| U1, U4 | 1×15 female header, 2.54 mm | C7499333 | 2 | ESP32 socket, one per row, 25.4 mm apart |
| U3 | **none** | — | — | **LM2596 soldered directly on header pins, M3 standoffs underneath** (25 Oct). The socket was dropped |
| DC2 | DC-005-20A barrel jack | C130239 (owned) | 1 | 24 V in. **5.5 × 2.1 mm, not 2.5.** Flush with the board edge |
| J2, J3 | WJ500V-5.08-04P | C42377749 | 2 | Probes. Pin 1 is the fused probe 24 V |
| J4, **J9** | WJ500V-5.08-03P | C72334 (owned) | **2** | J4 flow sensor. **J9: valve out, silkscreen COM CLOSE OPEN left to right.** OPEN and COM also take the solenoid, twin ferrules |
| J5 | WJ500V-5.08-02P | C8465 | 1 | Float switch, top edge |
| SB2 | 1×3 male header, 2.54 mm, PZ254V-11-03P | C2937625 (owned strip) | 1 | Flow sensor supply select. **Cap on 1 to 2, 5 V** |
| TP1 | 1×6 male header, 2.54 mm, PZ254V-11-06P | C492405 (owned strip) | 1 | Test header: +5V, GND, +3.3V, A, B, GND |

**Removed in G:** J6 (relay module header), SB3, and the J8/J10 JST XH
headers proposed on 27 Sep. Nothing connects to an external module.

**Terminal pitch closed:** all WJ500V footprints measure 5.08 mm in the
editor, despite the P5.00 in some footprint names.

### Passives

All 0805.

| Ref | Value | LCSC | Qty | Purpose | Fit? |
|---|---|---|---|---|---|
| R1, R2 | 680 Ω | C2907340 | 2 | RS-485 bias | always |
| R3 | 120 Ω | C2907224 | 1 | Bus termination | always |
| R4, R5 | 10 kΩ | C101405 | 2 | **Gate pull-downs (G)**, relays off during boot | always |
| R6 | **10 kΩ** | C101405 | 1 | Flow divider upper leg | **fit (5 V sensor, 2 Oct)** |
| R7 | **20 kΩ** | C2907240 | 1 | Flow divider lower leg | **fit** |
| R8 | 10 kΩ | C101405 | 1 | Float sense divider upper leg | for GPIO33 sensing |
| R9 | 20 kΩ | C2907240 | 1 | Float sense divider lower leg | same |
| R10 | — | — | 0 | Flow sensor pull-up | **Not fitted.** Sensor has an internal pull-up (2 Oct). DNP footprint stays empty |
| **R11, R12** | 680 Ω | C2907340 | 2 | **New in G.** Gate series resistors. Same part as R1/R2 | always |
| C1, C2, C3 | 100 nF | C495959 | 3 | Decoupling. C1 within 5 mm of U2 pin 8 | always |
| C4 | 470 µF | C106651 | 1 | 5 V bulk. **16 V is plenty** | always |

### Also needed at assembly

| Item | Qty | Note |
|---|---|---|
| 2.54 mm jumper cap | 1 | SB2. Owned |
| M3 standoff + screws | 2 | Support the soldered buck module through its two mounting holes |

---

## Interconnect

| Part | Qty | Note |
|---|---|---|
| Ferrule kit 0.25–1.5 mm² + crimper | 1 | Every stranded end into a screw terminal. **Twin ferrules** at J9 OPEN and COM |
| Shielded twisted pair, 2 × 2 × 0.34 | 5 m | A/B pair plus probe ground |
| Valve cable, 3-core | as needed | BL blue to J9 OPEN, BR brown to J9 CLOSE, SR yellow to J9 COM, from J9 on the board out through the top wall to the valve. Measure its OD for the gland |
| Solenoid cable, 2-core | as needed | DIN plug + to J9 OPEN, − to J9 COM, earth unused. **Shares one cable and the J9 gland with the valve** (30 Oct). **Find + first** (`ASSEMBLY.md`) |

**Removed in G:** the 5-core Dupont relay cable, the JST XH pigtails and
the bridge wire. Nothing inside the box is wired except the board.

**Probe cables land whole in J2 and J3**, all four wires: red 24 V
in pin 1, green GND in pin 2, blue A in pin 3, yellow B in pin 4.

---

## Power

| Ref | Part | Qty | Note |
|---|---|---|---|
| U3 | LM2596 buck module, 24 V → 5 V | 1 | Owned. 40 V input rating. **Not MP1584**, 28 V max is too close to 24 V. Soldered directly, **5.01 V** measured |
| — | SS34 Schottky, optional | 1 | In series with `+24V` if reverse polarity protection is wanted. Costs 0.4 V, irrelevant at 24 V |

3.3 V comes from the ESP32's own regulator (**3.28 V** measured). Nothing
else on the board draws from it beyond U2 and a few resistors, well
inside what the AMS1117 supplies.

A barrel jack hides polarity in a way a screw terminal did not, and
centre-negative supplies exist. The LM2596 will not survive 24 V
backwards. **This brick is confirmed centre-positive** (28 Sep).

**No heatsink on U3 (28 Sep).** The 5 V load is about 0.3 to 0.4 A
(ESP32 plus two relay coils at about 72 mA each, plus the flow sensor).
At 24 V in, the module loses roughly 0.5 to 0.7 W.

**24 V budget during a fill:** solenoid ≈0.7 A, valve 0.03 A, probes
≈0.1 A, buck input ≈0.1 A. ≈0.9 A through F2. Between fills ≈0.15 A.

**Flashing is over OTA.** First flash and any recovery happen with the
ESP32 lifted out of its sockets, so USB 5 V and `VIN` never meet. The
buck stays on the board.

---

## Valve circuit, on the board (G)

K1 and K2 switch the valve; Q1 and Q2 drive their coils from GPIO25 and
GPIO26. At rest K1's NC feeds the close wire. Opening needs both relays
on. The float's NC contact is the coil supply for both relays, so a
tripped float drops them and the valve drives closed with no firmware
involved. Full description in NETLIST.md section 4, picture in
`wiring-overview.html`.

**Flyback diodes.** D1 bridges OPEN and COM, D2 bridges CLOSE and COM,
across the valve windings. **COM is on the negative rail (bench test,
28 Sep)**, so the anodes go to COM (GND), cathode bands to OPEN and
CLOSE. That direction is fixed in copper. D3 and D4 sit across the
relay coils, cathode to `FLOAT_OUT`. All four are 1N4007. **K1 at rest
checked 26 Oct:** F3.2 beeps to J9 CLOSE, not to OPEN or GND.

---

## Enclosure

Printed, **screwless snap fit**, from `claude/BerkeyEnclosure.scad`
(OpenSCAD). **136.5 × 99 × 27.7 mm** with the lid on. Full design,
build steps and pre-print checks in `claude/ENCLOSURE.md`. First snap
fit print 4 Nov fitted well but felt a bit fragile; walls and lid went
from 1.6 to 2.0 mm for the reprint.

| Part | Qty | Note |
|---|---|---|
| Printed base and lid | 1 | **PETG** (ASA at its strain limit for the snap arms, PLA for fit tests only). Lid flush in a rebate, four snap arms click into windows in the walls; release by pushing a hook in through its window with a small screwdriver. Board held on printed pegs and pressed down by lid columns. Tilted vent slots in the walls, none in the lid. Labels engraved in the lid |
| Screws, inserts | 0 | **None** since 3 Nov |
| Cable gland, **M16 × 1.5**, nylon PA66, IP68, with locknut | **3** (5 in hand) | J2 and J3 probes and J9 valve plus solenoid (since 7 Nov), top wall. **Clamping range 4 to 8 mm** for the 7 mm probe lead. Locknut flats top and bottom (0.45 mm to the lid) |
| Cable gland, **M12 × 1.5**, nylon PA66, IP68, with locknut | **2** (5 in hand) | J4 flow and J5 float, top wall. **Clamping range 3 to 6.5 mm** |
| Mounting | — | **Taped** to the cupboard side, no holes or ears |

| Wall | Openings |
|---|---|
| Top (cable side) | J2 probe (M16), J3 probe (M16), J4 flow (M12), J5 float (M12), J9 valve and solenoid (M16 since 7 Nov) |
| Right | plain 11.5 mm hole for the right-angled DC2 plug |
| Left, bottom | vents and snap windows only |

**Metric thread only.** PG9 and PG11 glands look almost identical and
do not fit the 12.3 and 16.3 mm holes. Locknut on the inside.

> **The barrel jack costs an IP65 face, and that is accepted.** The box
> is splash resistant, not sealed. That is fine above the tanks in a dry
> room.

**Measure before printing:** gland locknut sizes (the collision check
uses estimates and flags the probe nuts as tight), the longest lead
under the board (must stay under the 3 mm standoffs). Full list in
`claude/ENCLOSURE.md` section 5.

---

## Plumbing

**Moved to `PLUMBING.md` (16 Oct).** As built (22 Nov): supply →
shutoff → flow sensor → ball valve → backup solenoid → restrictor (90°,
turns down) → lid inlet, MLCP pipe between every component, all threads
G½, Loctite 55 on every thread, Sanivesk (KIWA) fittings from Gamma.

---

## Backup solenoid (first build, ordered 9 Oct, arrived 16 Oct)

> **22 Nov 2026: this unit fails under mains pressure** (opens briefly,
> then stays shut with 23 V on the coil). Refund requested, replacement
> in "Still to buy". Position, wiring and the reasoning below carry over
> to the replacement.

**Ordered 9 Oct 2026, arrived 16 Oct:** AliExpress stainless NC
solenoid, "2W series", ½\" (DN15), **DC24V, NBR seal**, about €25.59.
**Female G½ both ends.** Viton rejected: it only pays off with hot water,
oils or chlorine, and Dutch tap water is cold and normally
unchlorinated. Neither seal is drinking water certified on this
listing, so the extra €3 bought nothing.

Directly after the motorised valve, before the lid inlet, **in a
horizontal pipe run with the coil upright** (its manual, 28 Oct; see
`PLUMBING.md`). Wired **in
parallel with the valve's open winding**: its two wires land in J9 OPEN
and J9 COM with twin ferrules, sharing the valve's cable and the J9
gland. No PCB change.

**How it behaves with that wiring.** The firmware holds both relays on
for the whole fill. On a stop, K1 drops at once, OPEN loses power and
the solenoid snaps shut in under a second, while the ball valve still
takes 10 to 15 s to close. So **the solenoid stops the flow every fill
and the ball valve closes dry behind it**. Overshoot falls from about
500 mL to a few millilitres. Keep `safety_margin_cm` at 3.5 anyway.

**Position reviewed 9 Oct, kept after the ball valve:**

- At rest the ball valve, the proven seal, holds mains pressure; the
  solenoid sees none. Before the ball valve, the solenoid's diaphragm
  would hold full pressure 24/7 and the ball valve would sit unstressed,
  which is backwards.
- Water between the two valves is trapped at whatever pressure remains;
  harmless.
- The flow sensor stays upstream of both and pressurised, unchanged.

**Accepted trade-off:** with two valves in series, the leak check only
sees a leak when **both** pass. A passing ball valve is hidden by a good
solenoid and vice versa. Once a year, lift the solenoid's ferrule from
J9 and run a fill: the leak check then tests the ball valve alone, which
is the one holding pressure at rest. Refit afterwards.

**Measured and found, 25 Oct:**

| Item | Result |
|---|---|
| Coil resistance | **34 Ω** → ≈0.7 A, ≈17 W at 24 V. Over the 0.45 A threshold, so **F3 is the 1.1 A part** |
| Operating pressure | Label: **from 0 MPa** → direct acting, fine at 2 L/min behind the restrictor |
| DIN plug | **Built-in LED**, polarity sensitive. **+ found 28 Oct:** right terminal of the insert as wired, to J9 OPEN; left to J9 COM (`ASSEMBLY.md`) |
| Orientation | **Horizontal pipe run, coil upright** (its manual, 28 Oct). No strainer: flush the run instead (`PLUMBING.md`) |

**Arrival checks, still to do:**

| Check | Why |
|---|---|
| Scratch test inside a port | Plated brass shows yellow; it goes back |
| Clicks open on 24 V, shuts cleanly | **Done on the board 28 Oct.** Repeat coil upright once mounted |
| Arrow with the flow | Diaphragm valves do not seal backwards |
| Coil temperature after a long fill | DC coils run warm when held. A fill is a few minutes, fine |
| Diode at its connector | D1 at J9 clamps the shared node; a second 1N4007 across the coil inside its plug covers the cable run. Band to + (OPEN) |

| Requirement | Status |
|---|---|
| 24 V **DC** coil, normally closed | Yes, label |
| **Direct acting, 0 bar minimum** | **Yes, 0 MPa on the label** |
| Coil within F3 | 0.7 A on the 1.1 A F3 |
| G½, 304 stainless body, NBR or EPDM seal | Scratch test pending |

---

## Open

Current list in `claude/ASSEMBLY.md`, "Next session". Parts side:

| Item | Status |
|---|---|
| **Replacement backup solenoid** | Choose and order; check coil current against F3 |
| **Current at DC2 during a wet fill** | F2 margin |
| **Restrictor setting and K factor** | Installed; calibration mode in the yaml |
| **Re-time the valve close under pressure** | 11 s dry |
| Board 2 | Two more C142747 needed |

---|---|
| **Bring-up of board 1** | Flash, relay test, Modbus, flow sensor, J9. `ASSEMBLY.md` |
| **Current at DC2 on the first wet fills** | F2 margin |
| **Buy the plumbing fittings** | Sanivesk at Gamma, `PLUMBING.md` |
| **Order a third stainless M16 gland** | The lid carries two probe glands (3 Oct) |
| **Solenoid: scratch test, + pin, bench click, arrow** | Coil and pressure type done |
| **Restrictor: scratch test, flow arrow** | Arrived 16 Oct |
| Swap the stainless body onto the 8 Nm motor | Check stem engagement and mounting screws |
| **Re-time the valve close** | Sets `safety_margin_cm`, `no_flow_grace_ms` and the valve-power hold in the config |
| **Measure the unrestricted flow rate** | Replaces the 7.5 L/min estimate. Free during the K-factor session |
| **K factor in the final installed position** | The 90° restrictor sits right before the sensor |
| Probe zero calibration | After final mounting. Two weighed 2 L additions |
| Spare element hole blanking plug | Confirm it is in. An open hole passes unfiltered water straight through |
| Board 2 | Two more C142747 needed |
| **Enclosure reprint** | PETG, 2.0 mm walls and lid (4 Nov). `claude/ENCLOSURE.md` |

---

## Changed 3 and 4 Nov 2026

| Item | Change |
|---|---|
| **Enclosure** | Redesigned as a screwless snap fit box in OpenSCAD (`claude/BerkeyEnclosure.scad`), replacing the FreeCAD macro. 136.5 × 99 mm footprint kept. Inserts and screws dropped. Solenoid shares the J9 cable and gland; no right wall gland, no DC2 tube. Printed 4 Nov, good fit, felt a bit fragile: walls and lid 1.6 → 2.0 mm, height 27.7 |
| **M3 heat-set inserts** | No longer used |

## Changed 25 and 26 Oct 2026

| Item | Change |
|---|---|
| **Board 1** | Assembled and power tested: 24 V after F1, F2, F3; 5.01 V; 3.28 V; nothing warm |
| **F3** | **C142747 1.1 A** instead of C462518 500 mA. Solenoid coil 34 Ω. The C462518 pair are spares |
| **F2** | Unchanged part, but now ≈0.9 A during a fill. Measure; 1.5 A hold if it runs hot |
| **U3** | LM2596 soldered directly with M3 standoffs; the 4-pin socket is dropped |
| **Solenoid** | Coil and pressure type closed. DIN plug LED found, polarity to identify |
| **Enclosure** | Spare M12 hole now used for the solenoid; blanking plug not needed. Buck height to re-measure without the socket (superseded 30 Oct to 4 Nov) |
| **Plumbing** | Sanivesk at Gamma first (20 Oct) |

## Changed 16 Oct 2026

| Item | Change |
|---|---|
| **PCB** | Rev G boards arrived. LCSC parts not yet |
| **Restrictor** | Arrived. 90° body, female G½ both ends. Now first after the shutoff, forming the vertical turn, **before** the flow sensor (reverses 3 Oct; reasoning in `PLUMBING.md`) |
| **Backup solenoid** | Arrived. Female G½ both ends. **Goes in with the first build, not version 2** |
| **Plumbing** | Moved to `PLUMBING.md`. MLCP between every component, gasket seal everywhere, KIWA only. The flat-face unions of 3 Oct are dropped |
| **Lid and float** | Lid arrived 10 Oct; 75 mm float chosen |

## Changed 9 Oct 2026

| Item | Change |
|---|---|
| **Backup solenoid** | Ordered: ½\", DC24V, NBR, stainless |
| **Solenoid position** | Reviewed and kept directly after the ball valve |
| **F3** | May become the 1.1 A part, depending on the solenoid's measured coil current (it did, 25 Oct) |

## Changed 3 Oct 2026

| Item | Change |
|---|---|
| **Water path** | Flow sensor moved from after the valve to first after the shutoff. It stays full and pressurised; the firmware's flow-with-valve-closed check now means a passing valve |
| **Plumbing** | Two flat-face unions specified by end type (superseded 16 Oct) |
| **Manual shutoff** | Received |
| **Enclosure** | Spare M12 hole on the right wall, level with J9. For the backup solenoid (superseded 30 Oct: shares the J9 gland) |
| **Backup solenoid design** | From "powered straight off the float contact" to "in parallel with the valve's open winding at J9" |
| **Upper chamber lid** | Three holes to four. The lower probe's cable crosses the upper chamber and leaves through its own lid gland. Stainless M16 tank glands 2 → 3, EPDM M16 washers 4 → 6 |
| **Float switch** | Confirmed: one fitted, the other is a spare |

## Changed in revision G

| Item | Change |
|---|---|
| **K1, K2, Q1, Q2, R11, R12, D3, D4** | Both relays and their MOSFET drivers on the board. The relay module becomes a spare |
| **D1, D2, J9** | Valve flyback diodes and the valve terminal on the board |
| **F3** | New PTC protecting the relay contacts and valve cable |
| **F2** | Moved from an inline cable fuse onto the board (C142747). The PSU is a brick; the inline holder and the barrel-to-screw adapter are dropped |
| **R4, R5** | Now gate pull-downs |
| **J6, SB3, relay cable** | Removed |
| **Board** | 100 × 80 → 130 × 80 mm |
| **24 V distribution block, diode carrier, relay bay** | Dropped. DC2 is the only power entry, the board the only thing in the box |
| **Enclosure** | Printed from the FreeCAD macro, 154 × 112 × 40 mm. All glands on the top wall. Probe glands M16 (superseded 4 Nov, see above) |
| **R6, R7, R10, SB2** (2 Oct) | Set by the flow sensor bench test: 10 kΩ, 20 kΩ, not fitted, 5 V |

## Changed in revision F

| Item | Change |
|---|---|
| **Probe 24 V** | Now through the board to J2.1 and J3.1, fused by F1. One cable per probe, no splitting in the box |
| **F1** | New on-board PTC |
| **Test points** | Five bare pads replaced by one 1×6 header, TP1 |
| **R10** | Kept as an empty DNP footprint |
| **U1/U4 swapped** | Corrects a left/right mirror of the ESP32 on the PCB |
| **U3 holes** | The module's two mounting holes are drilled, for standoffs |

## Dropped earlier

| Item | Why |
|---|---|
| **J7, the spare GPIO breakout** | Existed for a second RS-485 bus, a workaround from when the probes would not talk. That was fixed. GPIO32 and GPIO35 are unused. The name J7 is not reused |
| **Leak sensor on the spare GPIOs** | Deferred to a version 2 |
| J1 screw terminal for 24 V in | Replaced by DC2, a barrel jack |
| Solder bridge SB1 | A 0 Ω resistor at R6 did the same job; not needed now |
| Solder jumpers for SB2 and SB3 | Became 1×3 headers with caps; SB3 later removed |
| 470 µF at 35 V | It sits on the 5 V rail. 16 V is smaller |
| JLCPCB assembly for U2 | One SOIC-8 does not justify the setup fee |
| IP65 ABS junction box, 5 × M12 glands | Replaced by the printed enclosure in G |
| U3 socket | Buck soldered directly (25 Oct) |
| Heat-set inserts and lid screws | Snap fit enclosure (3 Nov) |

## Corrected along the way

| Claim | Correction |
|---|---|
| "No enable pins on an auto-direction part" | The THVD1406 SOIC-8 has RE on pin 2 and SHDN on pin 3. Both tie to `+3.3V` |
| Diodes "one per motor wire, band to the positive side" | They go across the windings, not in series. Polarity depends on which rail SR sits on |
| U1 as a single 30-pin ESP32 footprint | Two discrete 1×15 sockets, U1 and U4 |
| Unrestricted flow ~12 L/min, ~3 L overshoot | Revised to ~7.5 L/min and ~1.9 L. **Both are estimates** |
| "1N5408, not 1N4007" | 1N4007 (1 A) is ample for the valve's 0.25 A |
| Adhesive heatsink on the buck module | Not needed at 0.3 to 0.4 A |
| Flow sensor might need a pull-up (R10) | Bench 2 Oct: internal pull-up, R10 stays empty |
| GPIO names typed into the ESP32 symbols' pin number field | EasyEDA pairs pins and pads by number. Names go in the name field |
| M12 glands for the probe cables | The probe lead measures 7 mm. M16 |
| Flow sensor after the valve | Drains between fills and starts each fill dry. Moved first after the shutoff (3 Oct) |
| "Restrictor upstream keeps the closed valve off full line pressure" | A restrictor only drops pressure while water flows |
| "Restrictor must sit after the flow sensor" (3 Oct) | With the closed valve downstream the sensor stays full and pressurised either way. Restrictor now before it (16 Oct) |
| "Backup solenoid powered straight off the float contact" | On rev G the float switches the 5 V coil supply, not 24 V, and an always-on coil would sit hot 24/7. In parallel with the valve's open winding instead (3 Oct) |
| Lid with three holes | The lower probe's cable has to leave the upper chamber too. Four holes, two of them probe glands (3 Oct) |
| "Bonfix has KIWA, so alu-knel is fine for drinking water" | The KIWA certificate covers Alu-pers only; alu-knel is not certified (16 Oct) |
| F3 500 mA "wide margin" | True for the valve alone (0.03 A). The solenoid draws 0.7 A; F3 is 1.1 A (25 Oct) |
