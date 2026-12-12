# 9. Troubleshooting

Problems met while building this, what they looked like, and the fix.

---

## Modbus and probes

| Symptom | Cause | Fix |
|---|---|---|
| Correct requests go out, **nothing** ever comes back | Nobody listens on that address. Both new probes here came on address **2**, not 1 | Scan addresses with one probe on the bus |
| Replies arrive but are dropped as incomplete | ESPHome inter-frame timing regression (issue #17180) | Keep `rx_full_threshold: 1` and `rx_timeout: 2` in the `uart:` block |
| Every read fails with a Modbus exception | ESPHome merged neighbouring registers into one request; these probes reject that | `reuse_previous_range: false` on **every** probe sensor |
| Received frames start with a copy of the request | The transceiver hears itself. On the THVD1406, RE is tied low | Tie RE (and SHDN) high |
| One probe silent, the other fine | Wire not clamped in its terminal (bare stranded end) | Ferrules on every wire. Then try swapping the probe cables between J2 and J3 |
| Level drifts downward over days | Moisture in the probe's vent capillary | Cable must run upward to a dry end; never downhill into a chamber |
| Level jumps after the lid was off | Upper probe moved in its gland | Check the mark on the cable; remeasure the levels |

### Changing a probe address

With **only that probe** on the bus:

1. Write the new address with function `0x06` to register `0x0000`, sent to
   the probe's **current** address.
2. Save with function `0x06`, value 0, to register `0x000F`, sent to the
   probe's **new** address.

Sending the save to the old address changes the address only until the next
power cut. Power cycle and confirm the new address answers and the old one
does not. Label the probe immediately.

## Relays and valve

| Symptom | Cause | Fix |
|---|---|---|
| Relays never click; 3.3 V on the DevKit pin, 0 V at R11/R12 | Socket pins not soldered to their pads, though they look fine | Beep every used socket pin to its first part; reflow the socket rows |
| Relays will not switch on at all | Nothing in J5, so no coil supply | Float connected, or a bridge for bench tests |
| Float shows tripped with the float dry | Same: J5 empty, or the float wired to a wrong pin | |
| Valve stops half way after a stop | `valve_travel_hold` shorter than the real travel | Raise it above the measured travel |
| "No flow with valve open" right after opening | `no_flow_grace_ms` shorter than the opening travel | Raise it |
| Solenoid open at rest, closed during fills | Solenoid wired to CLOSE | Move it to OPEN |
| Solenoid clicks but its LED stays dark | Plug polarity reversed | Swap its two wires |
| Solenoid clicks without pressure, stays shut on the mains | Plunger sticking, or a pilot operated type behind the restrictor | Clean it; otherwise a direct or semi direct type |
| F3 trips the moment a relay closes | D1 or D2 fitted backwards | Bands to OPEN and CLOSE, anodes to GND |

## Fill logic

| Symptom | Cause | Fix |
|---|---|---|
| Fill refused | The log line `Refusing: <reason>` says why | |
| Fill status "waiting - nobody home" | Helper off, or entity id differs from `input_boolean.waterfilter_fill_permitted` | |
| "Aborted - needs clearing" | An abort latched | Read the reason in the log, fix, then press "Clear abort latch" |
| "Flow too high, check the restrictor" | Restrictor handle moved open | Set it back to the mark and check with one calibration run |
| Fills always abort on timeout | Real flow below `expected_flow_lpm` | Recalibrate the flow ([8-commissioning.md](8-commissioning.md)) |
| "Flow detected with valve closed" | A valve passing, or the leak check running during the closing travel | Check both valves; `valve_travel_hold` must exceed the travel |
| Float trips during normal fills | `upper_full_cm` too high | Lower it |
| Nothing fills after a firmware update | "Enable filling" is off after every flash | Switch it on |

## Breadboard builds with a MAX485

Only if you build this without the carrier board:

* The MAX485's `RO` output floats while it transmits. With a voltage divider
  on it, that reads as a low line, which the ESP32 takes as a UART break: a
  run of `0x00` bytes before every reply. Add a **4.7 kΩ pull-up from RO to
  5 V**, before the divider.
* A breadboard's centre gap splits every column. If the ESP32's RX wire lands
  on the wrong side of the divider resistor, it gets the full 5 V.
* A 5 V relay module driven from a 3.3 V GPIO may stay half energised. The
  board avoids this with MOSFET drivers.

## Parts

* **"Stainless" that is plated brass:** scratch inside a thread. Yellow means
  brass.
* **EasyEDA shows no LCSC stock:** the stock query timed out. Check on
  lcsc.com.
* **ESP-IDF compile error on `uint32` globals:** use `uint32_t`.
