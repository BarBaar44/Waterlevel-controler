# 3. Carrier board

A 130 × 80 mm two layer board that holds everything electrical: the ESP32
DevKit in a socket, the RS-485 transceiver, a 24 V to 5 V buck module, both
valve relays with their drivers, the flyback diodes and three resettable
fuses. Field cables land in screw terminals along the top edge; power enters
on a barrel jack on the right edge.

Designed in EasyEDA Pro. Fabrication files (Gerbers, schematic PDF) go in
[`hardware/pcb/`](../hardware/pcb/).

---

## What is on it

```
 top edge:   J2 probe1  J3 probe2  J4 flow  J5 float        J9 valve
             ┌──────────────────────────────────────────────────────┐
             │                                                      │
             │  RS-485 (U2)   TP1 test header     D1 D2            │
             │                                                      │
             │  ESP32        passives  SB2      Q2 R12 R5   K2 OPEN │
             │  (U1, U4                                              │
             │   sockets)                       Q1 R11 R4   K1 CLOSE│
             │               LM2596 buck (U3)                        │
             │                                  F1  F3  F2     DC2 ◄── 24 V
             └──────────────────────────────────────────────────────┘
             logic on the left                24 V switching on the right
```

| Block | Parts | Job |
|---|---|---|
| Power in | DC2, F2 | 24 V barrel jack, main fuse right behind it |
| 5 V supply | U3 (LM2596 module), C4 | 24 V to 5 V for the ESP32, relay coils and flow sensor |
| 3.3 V | the ESP32's own regulator | Transceiver and logic |
| Probe supply | F1 | Fused 24 V to both probe terminals |
| RS-485 | U2 THVD1406, R1 to R3, C1 | Modbus to both probes, 3.3 V, automatic direction |
| Valve drive | K1, K2, Q1, Q2, R4, R5, R11, R12, D1 to D4, F3 | Fail closed valve circuit, see below |
| Flow input | R6, R7, SB2 | 5 V sensor supply, divides the pulses to 3.3 V |
| Float | J5, R8, R9 | Float in the relay coil supply; divider so the ESP32 can read it |

## Connectors

All screw terminals have 5.08 mm pitch. Pin 1 of J2, J3, J4 and J9 is on the
**right** when you look at the board with the terminals at the top; the
silkscreen labels are what to go by, **except on J4** (see below).

| Terminal | Device | Pin 1 | Pin 2 | Pin 3 | Pin 4 |
|---|---|---|---|---|---|
| J2 | Upper probe | 24 V (red) | GND (green) | A (blue) | B (yellow) |
| J3 | Lower probe | 24 V (red) | GND (green) | A (blue) | B (yellow) |
| J4 | Flow sensor | supply, 5 V (red) | GND (black) | signal (yellow) | |
| J5 | Float switch | +5 V out | FLOAT_OUT back | | |
| J9 | Valve and solenoid | OPEN | CLOSE | COM (GND) | |
| DC2 | 24 V in | barrel 5.5 × 2.1, centre positive | | | |

> **J4 silkscreen error (rev G).** The labels for GND and the signal are
> swapped: the screw printed **SIG** is GND (pin 2) and the screw printed
> **GND** is the signal (pin 3). The copper matches the table above. Wire
> by function, and check before wiring: the screw printed SIG beeps to TP1
> GND. Wired by the print, the sensor has no ground and counts nothing.

| TP1 test header | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|
| Net | +5 V | GND | +3.3 V | RS-485 A | RS-485 B | GND |

## ESP32 pins used

| GPIO | DevKit pin | Socket pin | Net | Use |
|---|---|---|---|---|
| GPIO17 | TX2 | U4.9 | UART_TX | Modbus transmit |
| GPIO16 | RX2 | U4.10 | UART_RX | Modbus receive |
| GPIO25 | D25 | U1.8 | RELAY_IN1 | K1 driver |
| GPIO26 | D26 | U1.9 | RELAY_IN2 | K2 driver |
| GPIO27 | D27 | U1.10 | FLOW_IN | Flow pulses |
| GPIO33 | D33 | U1.7 | FLOAT_SENSE | Float state, read only |
| | VIN | U1.15 | +5V | Power in |
| | 3V3 | U4.15 | +3.3V | Regulator out |
| | GND | U1.14, U4.14 | GND | |

None of these are strapping pins. GPIO32 and GPIO35 are free.

> The DevKit plugs in **components up**, so the board sees it from the top.
> With the antenna towards the bottom edge, the EN row (U1) is on the right.
> Getting this mirrored puts 5 V on the 3.3 V pin.

## How the valve circuit works

```
 24V ─ F2 ─┬─ F3 ── K1 COM
           │         ├── NC ─────────────────────────── J9 CLOSE ── valve brown
           │         └── NO ── K2 COM
           │                     └── NO ─────────────── J9 OPEN ─── valve blue
           │                                                    └── solenoid +
           │                                            J9 COM ──── valve yellow/green
           │                                              (GND)  └── solenoid −
           │
 5V ── J5.1 ── float (NC) ── J5.2 = FLOAT_OUT ──┬── K1 coil ── Q1 ── GND   (GPIO25)
                                                └── K2 coil ── Q2 ── GND   (GPIO26)
```

| State | K1 | K2 | Result |
|---|---|---|---|
| At rest, boot, crash, power loss | off | off | 24 V on CLOSE: valve drives closed. Solenoid unpowered: shut |
| Filling | on | on | 24 V on OPEN: valve opens, solenoid open |
| Stop | off | on for 20 s more | CLOSE driven at once, solenoid shuts at once. K2 then drops so a welded K1 cannot reopen |
| Float lifted | forced off | forced off | Coils have no supply: same as at rest, whatever the ESP32 does |

* **D1** sits across OPEN and COM, **D2** across CLOSE and COM, anodes to GND,
  bands to OPEN and CLOSE. They clamp the motor and solenoid spikes at the
  relay contacts. Fitted backwards, they short 24 V the moment a relay closes.
* **D3, D4** sit across the relay coils, bands to FLOAT_OUT.
* **R4, R5** (10 kΩ) hold the MOSFET gates low while the ESP32 boots, so the
  relays never twitch on reboot. **R11, R12** (680 Ω) are gate resistors.
* The valve's common (yellow/green) is on the **negative** side (GND). This
  was confirmed by test and is fixed in copper.

## Other circuit details

* **RS-485:** U2 runs from 3.3 V, so no level shifting is needed. Its RE and
  SHDN pins are both tied **high** for automatic direction; tying RE low makes
  it echo every transmitted byte back into the receiver. R1/R3/R2
  (680/120/680 Ω) bias and terminate the bus.
* **Flow divider:** R6 10 kΩ over R7 20 kΩ brings the sensor's 5 V pulses to
  3.33 V. R10 (pull-up) stays empty because this sensor has its own pull-up.
* **Float divider:** R8 10 kΩ over R9 20 kΩ reads FLOAT_OUT: about 3.3 V when
  dry, low when tripped. Do **not** enable the ESP32's internal pull-up on
  GPIO33: it holds the pin near 1 V when tripped, which is not a valid low.
* **Fuses:** F1 100 mA protects the probe supply, F3 1.1 A the valve and
  solenoid cables, F2 1.1 A everything. A fill draws about 0.9 A through F2.
  If F2 runs hot or trips in your build, a 1.5 A hold 1812 part fits the same
  pads.

## Parts list

Quantities are per board. LCSC numbers as fitted.

| Ref | Part | LCSC | Package |
|---|---|---|---|
| U1, U4 | Female header 1×15, 2.54 mm | C7499333 | THT |
| U2 | THVD1406DR RS-485 transceiver | C5215918 | SOIC-8 |
| U3 | LM2596 buck module, set to 5.0 V | (module) | soldered on header pins, M3 standoffs |
| K1, K2 | Relay Songle SRD-05VDC-SL-C, 5 V coil, 10 A 30 V DC | C35449 | THT |
| Q1, Q2 | N-MOSFET AO3400A | C20917 | SOT-23 |
| D1 to D4 | 1N4007 | (any) | DO-41 |
| F1 | PTC 1206L010/60NRL, 100 mA hold | C18198325 | 1206 |
| F2, F3 | PTC Littelfuse 1812L110/33MR, 1.1 A hold | C142747 | 1812 |
| DC2 | DC-005-20A barrel jack, 5.5 × 2.1 mm | C130239 | THT |
| J2, J3 | Screw terminal WJ500V-5.08-04P | C42377749 | THT |
| J4, J9 | Screw terminal WJ500V-5.08-03P | C72334 | THT |
| J5 | Screw terminal WJ500V-5.08-02P | C8465 | THT |
| SB2 | Male header 1×3, 2.54 mm, plus jumper cap | C2937625 | THT |
| TP1 | Male header 1×6, 2.54 mm | C492405 | THT |
| R1, R2, R11, R12 | 680 Ω | C2907340 | 0805 |
| R3 | 120 Ω | C2907224 | 0805 |
| R4, R5, R6, R8 | 10 kΩ | C101405 | 0805 |
| R7, R9 | 20 kΩ | C2907240 | 0805 |
| R10 | not fitted | | 0805 |
| C1, C2, C3 | 100 nF | C495959 | 0805 |
| C4 | 470 µF 16 V electrolytic | C106651 | 8 mm radial |

Plus 2 × M3 standoffs and screws under the buck module.

**Fabrication** (JLCPCB): 2 layers, 1.6 mm, 1 oz copper, lead free HASL.
Hand assembly; the single SOIC-8 does not justify paid assembly.

## Settings after assembly

| Item | Setting | Why |
|---|---|---|
| SB2 jumper | pins 1 to 2 (5 V) | The YF-B1-S runs at 5 V |
| R6, R7 | 10 kΩ, 20 kΩ fitted | 5 V pulse divider |
| R10 | empty | Sensor has its own pull-up |
| U3 output | 5.0 V, set **before** soldering it in | |

For a different flow sensor: a 5 V open collector sensor needs R10 = 4.7 kΩ;
a 3.3 V sensor needs SB2 on 2 to 3, R6 = 0 Ω and R7 empty (plus R10 = 10 kΩ if
open collector).

## Assembling the board

Solder from the **smallest parts to the biggest**: 0805 resistors and
capacitors, SOT-23 MOSFETs, the SOIC-8 transceiver (flux, drag solder), 1206
and 1812 fuses, diodes, headers and sockets, terminals, C4, relays, barrel
jack, and the buck module last. About 330 °C for small parts, 350 to 370 °C
for the 1812 pads and the barrel jack lugs.

Then test in stages, **with the ESP32 out of its socket** and nothing in J5:

| Step | Check | Expect |
|---|---|---|
| 1 | Bare board: each rail to GND | No shorts |
| 2 | U2: continuity on all 8 legs, no bridges | |
| 3 | D1 to D4 in diode mode | About 0.55 V forward, bands as on the silkscreen |
| 4 | Unpowered, F3 output to J9 | Beeps to **CLOSE**, silent to OPEN and to GND (K1 at rest) |
| 5 | RS-485 at TP1, unpowered | A to B about 110 Ω |
| 6 | **Every used socket pin to its first part**: D25 to R11, D26 to R12, D27 to R7, D33 to R8/R9, TX2 to U2 pin 4, RX2 to U2 pin 1, plus VIN, 3V3 and both GND | Beep. A socket pin can look soldered and not touch its pad |
| 7 | Power on, no ESP32 | 24 V after F1, F2, F3; **5.0 V** at TP1 pin 1; nothing warm |
| 8 | Power off, seat the ESP32, power on | **3.3 V** at TP1 pin 3; nothing warm |

**Never connect USB and board power at the same time.** The DevKit's VIN sits
directly on the USB 5 V line. Do the first flash with the ESP32 out of the
board, on USB; after that, flash over WiFi.

Continue with [8-commissioning.md](8-commissioning.md).
