# 7. ESPHome and Home Assistant

The firmware is one ESPHome file, [`waterfilter.yaml`](../waterfilter.yaml).
All fill logic runs on the ESP32; Home Assistant only grants permission and
shows status. Requires ESPHome 2026.1 or newer (ESP-IDF framework).

---

## Before you compile

### Secrets

`waterfilter.yaml` reads three values from your `secrets.yaml`:

| Secret | Use |
|---|---|
| `wifi_password` | WiFi password |
| `wifi_bck` | Password of the fallback hotspot |
| `berkey-fill_key` | API encryption key (32 bytes, base64; generate one with `esphome` or on the ESPHome docs page) |

### Shared packages

WiFi, API, OTA and two diagnostic sensors come from shared packages in
[BarBaar44/ESPHome](https://github.com/BarBaar44/ESPHome) (`generic/wifi.yml`,
`generic/api_ota.yml`, `generic/generic_sensors.yml`). Those use this
author's network name. In your own build, replace the `packages:` block with
the equivalent:

```yaml
wifi:
  ssid: !secret wifi_ssid
  password: '${WIFI_passwd}'
  ap:
    ssid: '${device_name} Fallback Hotspot'
    password: '${fallback_passwd}'

captive_portal:

api:
  encryption:
    key: '${device_key}'

ota:
  - platform: esphome
    encryption: {}   # OTA encrypted with the API key
```

`device_name` must stay at most 15 characters: the fallback hotspot name is
built from it, and an SSID is limited to 32.

### Home Assistant helper

Create a toggle helper (Settings → Devices & services → Helpers → Toggle)
named so its entity id is **`input_boolean.waterfilter_fill_permitted`**.
Filling only happens while it is on. Drive it from presence, for example:

```yaml
automation:
  - alias: Berkey fill permitted when someone is home
    triggers:
      - trigger: state
        entity_id: zone.home
    actions:
      - action: >-
          input_boolean.turn_{{ 'on' if states('zone.home') | int(0) > 0 else 'off' }}
        target:
          entity_id: input_boolean.waterfilter_fill_permitted
```

Turning it off during a fill aborts the fill.

## Flashing

First flash: take the ESP32 **out of the board** and flash it over USB
(`esphome run waterfilter.yaml`). Never have USB and board power connected at
the same time. After that, flash over WiFi.

---

## Settings (substitutions)

Everything you may need to tune is in the `substitutions:` block at the top.

### Chamber levels: measure these on your own filter

| Setting | Value here | Meaning | How to set it |
|---|---|---|---|
| `ml_per_cm` | 366 | Water per cm of depth in the **lower** chamber | π × r² for your chamber; 21.6 cm diameter gives 366 |
| `upper_ml_per_cm` | 290 | Water per cm in the **upper** chamber, elements included | Run a known volume into the upper chamber (a weighed calibration run) and divide by the rise. 290 here with 2 elements |
| `lower_full_cm` | 18.5 | Highest the lower chamber may get | Lower probe reading where it overflows, minus at least 0.5 cm (overflow here: 19.0) |
| `upper_full_cm` | 17.5 | Highest the upper chamber may get | Below the upper probe reading where the float trips (here: 18.2) |
| `fill_below_cm` | 3.0 | An automatic fill starts when the lower chamber is below this | A little above the lower probe's empty reading (here: −0.4) |

These numbers depend on your probe heights and on the number of filter
elements, so measure them ([8-commissioning.md](8-commissioning.md)).

### Safety

| Setting | Value | Meaning |
|---|---|---|
| `safety_margin_cm` | 1.0 | Kept free in the **lower** chamber, which has no hardware cutout. A planned fill ends the lower near 17.5. Covers a normal overshoot (about 0.7 cm); a stuck solenoid (about 1.5 cm) would reach the overflow |
| `upper_margin_cm` | 0.5 | Kept free in the upper chamber. A normal stop (solenoid closing, up to 5 s probe poll) overshoots about 0.85 cm and stays under the float. If the solenoid fails, the ball valve alone overshoots about 1.9 cm and the float ends the fill: a deliberate choice for a full chamber |
| `min_fill_cm` | 2.0 | No fill smaller than this |
| `probe_stale_ms` | 60000 | A probe silent this long counts as missing |
| `no_flow_grace_ms` | 25000 | Abort if no flow this long after opening. **Must exceed the valve travel** |
| `valve_travel_hold` | 20s | How long K2 stays on after a stop. **Must exceed the valve travel**, or the valve freezes part way |

### Fill timeout

| Setting | Value | Meaning |
|---|---|---|
| `expected_flow_lpm` | 2.1 | Your measured fill rate after setting the restrictor (2.1 is the author's) |
| `timeout_factor` | 1.5 | Slack on the expected duration. Room for pressure dips when other taps on the same pipe are in use |
| `valve_travel_s` | 20 | Added for the opening travel |
| `max_fill_seconds` | 300 | Hard ceiling |

Timeout per fill = allowed litres ÷ `expected_flow_lpm` × 60 × `timeout_factor`
+ `valve_travel_s`, never above `max_fill_seconds`. Reaching it is an abort.
If the real flow is lower than `expected_flow_lpm`, fills abort early: the
safe direction, and a sign to recalibrate.

### Flow too high

| Setting | Value | Meaning |
|---|---|---|
| `max_flow_lpm` | 4.0 | Abort a fill when the flow stays above this |
| `high_flow_s` | 5 | Seconds in a row above `max_flow_lpm` before the abort |

The restrictor handle cannot be locked. If it drifts open, the overshoot
while the valve closes grows with the flow, so a fill above about twice the
calibrated rate is aborted ("flow too high, check the restrictor").
Calibration runs are not checked, since the unrestricted run is meant to
exceed it.

### Flow sensor and calibration

| Setting | Value | Meaning |
|---|---|---|
| `pulses_per_litre` | 935 | Flow sensor K factor, the author's unit calibrated installed at 2.1 L/min. **Calibrate yours** |
| `cal_settle` | 15s | Calibration skips this long (the valve opening) before timing |

### Identity

`device_name`, `friendly_name`, `device_description`, `area` and the
`esphome: name:` are free to change.

---

## Hardware configuration in the file

| Block | Setting | Why |
|---|---|---|
| `uart` | GPIO17 TX, GPIO16 RX, 9600 8N1 | The probes' bus settings |
| `uart` | `rx_full_threshold: 1`, `rx_timeout: 2` | Workaround for ESPHome issue #17180: without it, replies arrive in pieces and are dropped |
| `modbus` | no `flow_control_pin` | The THVD1406 switches direction by itself |
| `modbus` | `send_wait_time: 500ms`, `turnaround_time: 600ms` | Bus timing; two requests every 5 s |
| `modbus_controller` | addresses 0x01 (upper) and 0x02 (lower), every 5 s | |
| level sensors | holding register 0x0004, `S_WORD`, ÷ 10, **`reuse_previous_range: false`** | The probes reject multi-register reads; without this ESPHome merges them and every read fails |
| `pulse_counter` | GPIO27, no pull-up, every 1 s | Sensor drives the line itself |
| float | GPIO33, inverted, **no pull-up**, 200 ms debounce | The board's divider sets the level |
| relays | GPIO25 (K1), GPIO26 (K2), `restore_mode: ALWAYS_OFF`, not inverted | High = relay on |
| `esp32` | `framework: esp-idf` | |

Do not add a `debug:` block to the UART: it competes for the same bytes. To
see Modbus frames, set `logger: level: VERBOSE` and uncomment the `logs:`
block.

---

## Entities in Home Assistant

| Entity | Type | What it is |
|---|---|---|
| Upper chamber level, Lower chamber level | sensor, cm | Probe readings |
| Flow rate | sensor, L/min | From the flow sensor |
| Flow total pulses | sensor | Running pulse count |
| Water filtered total | sensor, L | All water filtered, calibration runs excluded. Kept through reboots and updates |
| Water since filter change | sensor, L | The same, since "Filters replaced" was last pressed |
| Allowed addition | sensor, cm | How much a fill may add right now |
| Fill volume so far | sensor, L | During a fill |
| Fill status | text | `idle`, `filling`, `calibrating`, `disabled`, `waiting - nobody home`, `aborted - needs clearing` |
| Upper float switch tripped | binary sensor | |
| **Enable filling** | switch | Master switch, **off after every flash**. Keep off until commissioning is complete |
| Valve open command, Valve open circuit enable | switches | K1 and K2 directly. For testing only |
| Fill now | button | Manual fill. Skips the "lower chamber nearly empty" condition, none of the safety checks |
| Stop fill | button | Ends a fill as an abort |
| Clear abort latch | button | Needed after any abort before filling again |
| Filters replaced | button | Press after fitting new filters: sets "Water since filter change" to 0 |
| Calibration run time, Calibration water weight | numbers | Calibration inputs |
| Calibration run | button | Starts a calibration run |
| Calibration active | binary sensor | On until the valve has fully closed |
| Calibration total pulses, steady pulses per minute, pulses per litre, steady flow | sensors | Calibration results |
| Uptime, WiFi signal | sensors | From the shared package |

## How a fill runs

1. Every 30 s the controller checks: filling enabled, permission on, API
   connected, no abort latched, float not tripped, both probes fresh, lower
   chamber below `fill_below_cm`, and "Allowed addition" at least
   `min_fill_cm`.
2. It computes the target upper level, the allowed volume and the timeout.
3. K2 on, 200 ms later K1 on. Valve and solenoid open.
4. Every second: aborts are checked first, then the two normal stops.
5. On a stop K1 drops at once (solenoid shuts, valve starts closing). K2
   drops 20 s later.
6. Every 10 s, while idle and after that 20 s: any flow above 0.2 L/min means
   a valve is passing. Latched, valves forced closed.
