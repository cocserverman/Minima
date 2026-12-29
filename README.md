<p align="center">
  <img src="assets/logo.svg" alt="MINIMA — standalone system monitor suite for Rainmeter" width="100%">
</p>

<p align="center">
  <a href="https://github.com/cocserverman/Minima/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/cocserverman/Minima?style=flat-square&color=FF6A00&labelColor=101010"></a>
  <img alt="Rainmeter 4.5+" src="https://img.shields.io/badge/Rainmeter-4.5%2B-101010?style=flat-square">
  <img alt="Windows" src="https://img.shields.io/badge/platform-Windows-101010?style=flat-square">
  <img alt="Sensors: built-in Windows counters" src="https://img.shields.io/badge/sensors-built--in%20counters-101010?style=flat-square">
  <img alt="HWiNFO fallback optional" src="https://img.shields.io/badge/HWiNFO-fallback%20optional-101010?style=flat-square">
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-101010?style=flat-square"></a>
</p>

<p align="center">
  <b>A quiet, standalone system monitor suite for your desktop.</b><br>
  CPU · RAM · GPU · Storage — plus Clock, Weather, Player, Recycle Bin and Settings.
</p>

<p align="center">
  <img src="assets/preview.svg" alt="Minima 2.0 preview: system monitor with built-in counters, optional HWiNFO fallback, and Clock, Weather, Player, Recycle Bin and Settings companion skins" width="100%">
</p>

<img src="assets/divider.svg" width="100%" alt="">

## About

Minima shows what your machine is doing and nothing else. Large numbers set in light, generously spaced type; thin hairline bars carry the rest. It borrows its visual language from the editorial minimalism of the **Mond** skin by ApexXx-SenSei and applies it to hardware monitoring.

**Minima 2.0 is standalone by default.** CPU, RAM, storage, temperatures and GPU load come from Rainmeter's own measures and Windows performance counters — no CPU-Z, HWiNFO or other monitoring app needs to be installed or running. If your hardware does not expose a sensor through Windows, HWiNFO remains available as an optional fallback, switchable inside the bundled **Minima Settings** skin, with a setup guide right there in the panel.

The package is now a complete suite: the system monitor plus the five Mond companion skins (**Clock**, **Player**, **Recycle Bin**, **Weather**, **Settings**) all live under one `Skins\Minima` folder with shared resources, fonts and variables, rebranded and wired together as Minima while keeping Mond's attribution.

## Features

- **Standalone by default:** `MetricsMode=Self` uses Rainmeter built-ins (`CPU`, `PhysicalMemory`, `FreeDiskSpace`) and Windows performance counters via `UsageMonitor`. No helper process, driver or third-party monitoring app.
- **Real readings without another app:** CPU temperature from Windows Thermal Zone Information, GPU load from GPU Engine counters, NVIDIA dGPU load and temperature from NVIDIA GPU counters, and iGPU temperature from its thermal zone.
- **HWiNFO fallback in one click:** choose **HWiNFO fallback** in Minima Settings if a reading shows `--`. The old label/sensor matching behavior is kept, and unused source measures are disabled so the inactive mode costs nothing.
- **iGPU / dGPU aware:** shows whichever GPU is working and marks it with a small orange `iGPU` / `dGPU` tag.
- **One quiet suite:** Minima monitor, Clock, Player, Recycle Bin, Weather and Settings share one `@Resources` folder, one `Variables.inc`, fonts and language files.
- **Settings panel built for real screens:** a compact 720×648 panel with the metrics-source switch, the complete HWiNFO fallback guide, clock/units, colors, language, weather location and player selection.
- **Resizable and themeable:** scroll over a skin to resize; colors, labels and layout are plain variables in one file.
- **No extra plugins:** only Rainmeter's built-in measures, the bundled `sensors.lua`, and the plugins already part of Rainmeter / Mond (NowPlaying, InputText, RecycleManager, WebParser, SysInfo, RainRGB4 for color picking).

## Requirements

| Requirement | Why | Get it |
|---|---|---|
| **Rainmeter 4.5+** | The skin engine | [rainmeter.net](https://www.rainmeter.net/) |
| **Windows 10 / 11** | `GPU Engine` and thermal-zone counters for Self mode | Included with Windows |
| **HWiNFO64** (optional) | Fallback for sensors Windows does not expose | [hwinfo.com](https://www.hwinfo.com/) · [download](https://www.hwinfo.com/download/) |
| **Fonts** | Quicksand, Anurati, Aquatico | Bundled in `Skins\Minima\@Resources\Fonts` — Rainmeter loads them automatically, no separate install needed |

Windows only (a Rainmeter limitation). If a font is missing, Windows substitutes a system font and everything still works.

## Installation

### 1. Install Rainmeter
Install [Rainmeter 4.5 or newer](https://www.rainmeter.net/). You do **not** need HWiNFO for the default mode.

### 2. Install Minima
Download `Minima_2.0.0.rmskin` from the [latest release](https://github.com/cocserverman/Minima/releases/latest) and double-click it. Rainmeter installs and loads the skin.

<details>
<summary>Manual install</summary>

Copy `Skins\Minima` into `Documents\Rainmeter\Skins\`, then in Rainmeter choose **Refresh all** and load `Minima\Minima.ini`.

</details>

### 3. Load the suite
- **Minima monitor:** Manage Rainmeter → Skins → Minima → `Minima.ini` → Load. It works immediately with built-in Windows counters.
- **Companion skins:** load any of `Clock`, `Player`, `Recycle Bin` or `Weather` from the same Minima folder.
- **Settings:** right-click the Minima monitor → **Settings...**, or load `Minima\Settings\Settings.ini` from Manage Rainmeter. Double-clicking the Clock or Weather skin also toggles Settings.

> Existing users upgrading from Minima 1.x: the widget still lives at `Minima\Minima.ini`. Your old `Variables.inc` is replaced by the 2.0 suite file; copy any custom colors or layout values you want to keep.

## Optional HWiNFO fallback

Self mode is the default and needs nothing else. Use the fallback only if a CPU/GPU temperature or load shows `--` on your machine, or you prefer HWiNFO's vendor-specific sensors. The same guide is shown inside Minima Settings.

1. **Install HWiNFO64** (free) and launch it in **Sensors-only** mode — or leave the main window open with the Sensors window running.
2. **Flag the readings you want.** In the Sensors window, right-click each reading and choose **Report value in Gadget**:

   | Reading | Typical HWiNFO labels | Used for |
   |---|---|---|
   | CPU temperature | `CPU Package` and/or `Core Max` | CPU temperature |
   | GPU load | `GPU Core Load`, `GPU Total Usage`, `GPU D3D Usage` or `GPU Utilization` | GPU load |
   | GPU temperature | `GPU Temperature` or `GPU Core Temperature` | GPU temperature |

   Flag only what your machine has. On hybrid laptops, flag **both** GPUs: Minima tells them apart by sensor name (`NVIDIA` / `dGPU` versus `iGPU` / `Intel ...`).

3. **Keep HWiNFO ready.** In HWiNFO's settings, enable **Start with Windows** and **Minimize Sensors on Startup** (names vary slightly by version). Minima reads HWiNFO's values only while HWiNFO is running.
4. **Switch Minima over.** Open **Minima Settings → SYSTEM MONITOR** and click **`* HWiNFO fallback`**, then refresh all skins if needed. Minima reads the flagged values from `HKCU\Software\HWiNFO64\VSB` every second.
5. **Check it if a value stays `--`.** Open `regedit` at `HKEY_CURRENT_USER\Software\HWiNFO64\VSB` — you should see `Label0`, `Sensor0`, `Value0`, and so on. Custom labels and sensor filters live in `@Resources\Variables.inc` (`HwCpuTempLabel`, `HwGpuLoadLabel`, `HwGpuTempLabel`, `HwIGpuSensor`, `HwDGpuSensor`).

Switch back at any time with **`* Built-in counters (default)`** in Settings. In Self mode, the HWiNFO registry slot measures are disabled, so the fallback has no running cost.

## Suite skins

Everything lives under `Skins\Minima`:

| Skin | File | What it does |
|---|---|---|
| **Minima** | `Minima.ini` | The system monitor: CPU, RAM, GPU and Storage rows. Right-click for size presets and **Settings...** |
| **Clock** | `Clock\Clock.ini` | Day, date and time (24-hour or 12-hour from Settings). Double-click toggles Settings |
| **Weather** | `Weather\Weather.ini` | Local temperature and conditions from a weather.com location code; Celsius/Fahrenheit from Settings. Double-click toggles Settings |
| **Player** | `Player\Player.ini` | Now-playing artist/title, progress bar (click to seek) and previous / play-pause / next buttons |
| **Recycle Bin** | `Recycle Bin\Recycle Bin.ini` | Recycle Bin item count and size with filled/empty icons. Left-click opens the Recycle Bin; right-click triggers Empty Recycle Bin |
| **Settings** | `Settings\Settings.ini` | Control panel for the whole suite: metrics source + HWiNFO guide, clock format, temperature unit, colors, language, weather location and music player |

Companion notes:

- **Weather** needs an internet connection and uses the skin's existing upstream feed (`wxdata.weather.com`). Find your location code at [weather.codes](https://weather.codes/) and enter it in Settings (or `Location=` in `Variables.inc`).
- **Player** supports the NowPlaying players listed in Settings: MediaMonkey, iTunes, Windows Media Player, Winamp, AIMP, and Foobar2000 / MusicBee through CD Art Display (`Player=CAD`). Foobar2000 and MusicBee both use the CAD option.
- **Languages:** English, French and Serbian are included in `@Resources\Language`; click **Translate guide ->** in Settings to add another.
- **Resize:** scroll the mouse wheel over a companion skin to change its local `Scale`. Clock, Weather, Player and Recycle Bin remember their own sizes, and their text/button colors follow the shared `TextColor` and `ButtonColor` variables.

## Using Minima

| Action | How |
|---|---|
| Move | Drag the widget |
| Resize | Scroll the wheel over the widget (5 % steps, 0.6×–2.5×) or right-click for presets: Small (0.75×), Medium (1×), Large (1.25×), XL (1.5×), XXL (2×) |
| Open Settings | Right-click the widget → **Settings...** |
| Which GPU is active? | The orange tag at the end of the GPU label row: `iGPU` or `dGPU` |

### How the GPU tag decides

- **Self mode (default):**
  - If a dGPU is present and no iGPU is detected, Minima shows the dGPU.
  - Otherwise the dGPU counts as "in use" when it is awake (temperature above 0 °C) **and** its load is at or above `GpuThreshold` percent; then Minima shows the dGPU. In every other case it shows the iGPU.
  - iGPU load is the total `GPU Engine` utilization minus the NVIDIA dGPU's share, clamped to 0–100 %.
  - A sleeping dGPU reports 0 °C, which Minima displays as `--` (0 means asleep, not 0 degrees).
- **HWiNFO fallback mode:** the previous rule — show the dGPU when there is no iGPU load reading, or when the dGPU is awake and at/above `GpuThreshold`.

> Rainmeter has no drag-to-resize for skins, which is why resizing uses the wheel and the right-click menu.

## Minima Settings

Open Settings from the Minima widget's right-click menu, by loading `Minima\Settings\Settings.ini`, or by double-clicking Clock or Weather. Everything writes to `Skins\Minima\@Resources\Variables.inc` and refreshes the suite automatically; the **Close Settings** button only closes the panel.

| Section | What you can do |
|---|---|
| **System Monitor** | Shows the active source. Click **Built-in counters (default)** or **HWiNFO fallback** to switch `MetricsMode`. The panel includes the step-by-step HWiNFO setup guide. |
| **Clock & Units** | Switch the Clock between **24 HOUR** and **12 HOUR**; switch Weather between **Celsius** and **Fahrenheit**. |
| **Colors** | **Text color** for Clock/Weather/Player/Recycle Bin text, and **Player button color** (also tints the Recycle Bin icon). Click a swatch to open the color picker (RainRGB4). |
| **Language & Weather** | Click the Language field, type a language name and press Enter (`English`, `French`, `Serbian`). Click the Location code field to enter a new weather.com code, or use **Find on weather.codes ->**. |
| **Music Player** | Pick the player the Player skin should control: MediaMonkey, iTunes, Windows Media Player, Winamp, Foobar2000, AIMP or MusicBee. |
| **Footer** | Note that changes are saved to `@Resources\Variables.inc`; **Close Settings** hides the panel. |

## Configuration

Everything lives in `Skins\Minima\@Resources\Variables.inc`. Edit it in a text editor, save, then **Refresh all** in Rainmeter. Comments must be on their own line (no inline comments). Settings writes the same file for you.

### System monitor

| Variable | Default | What it does |
|---|---|---|
| `MetricsMode` | `Self` | Metrics source: `Self` = built-in Windows counters (default), `HWiNFO` = optional fallback. Normally changed in Settings |
| `Drive` | `C:` | Drive shown in the Storage row |
| `Scale` | `1` | Minima widget size (0.6–2.5). Written by scrolling / size presets |
| `CpuZone` | `\_TZ.CPUZ` | Thermal Zone Information instance used for CPU temperature in Self mode. Falls back to the hottest zone if unavailable |
| `GpuIGfxZone` | `\_TZ.GFXZ` | Thermal Zone Information instance used for iGPU temperature in Self mode |
| `GpuThreshold` | `5` | dGPU load (%) at which it counts as in use |
| `HwRegKey` | `Software\HWiNFO64\VSB` | Registry key HWiNFO writes flagged sensors to |
| `HwSlots` | `10` | How many `Label/Sensor/Value` sets (0–9) are scanned |
| `HwCpuTempLabel` | `CPU Package\|Core Max` | HWiNFO CPU temperature labels; first match wins |
| `HwGpuLoadLabel` | `GPU Core Load\|GPU Total Usage\|GPU D3D Usage\|GPU Utilization` | HWiNFO GPU load labels; first match wins |
| `HwGpuTempLabel` | `GPU Temperature\|GPU Core Temperature` | HWiNFO GPU temperature labels; first match wins |
| `HwIGpuSensor` | `iGPU\|Intel UHD\|Intel Iris\|Intel Xe\|Intel HD` | Sensor-name substrings that identify the iGPU |
| `HwDGpuSensor` | `dGPU\|NVIDIA` | Sensor-name substrings that identify the dGPU |
| `FontTitle` / `FontBody` | `Anurati` / `Quicksand` | Title and body fonts, bundled in `@Resources\Fonts` |
| `ColText` … `ColAccent` | `FFFFFF`, `EAEAEA`, `B8B8B8`, `858585`, `FFFFFF26`, `FF6A00` | Minima palette: text, soft text, muted text, labels, bar track (with alpha), orange accent |
| `ColBg` | `0,0,0,1` | Panel behind the widget as R,G,B,A. Alpha `1` is invisible but draggable; try `16,16,16,170` for a dark panel |
| `TitleSize`, `FsLabel`, `FsBig`, `FsPct`, `FsSide`, `W`, `P`, `SkinW`, `SkinH`, `Y1`–`Y4`, `OffBig`–`OffBar`, `BarH`, … | scaled by `#Scale#` | Minima layout. Change the number before `*`, not `Scale`. If you change `W` or `P`, also update `SkinW = W + 2*P` and `SkinH = Y4 + OffBar + BarH + P` |

### Companion skins

| Variable | Default | What it does |
|---|---|---|
| `Language` | `English` | Language file used by Clock, Recycle Bin and Weather (`English`, `French`, `Serbian`) |
| `Location` | `SPXX0050` | Weather.com location code for the Weather skin |
| `Unit` | `m` | Weather temperature unit: `m` = Celsius, `f` = Fahrenheit |
| `Format`, `Hidden`, `Hidden2` | `H`, `0`, `1` | Clock 24-hour / 12-hour selection (Settings updates these together) |
| `Player` | `Winamp` | Music player for the Player skin: `MediaMonkey`, `iTunes`, `WMP`, `Winamp`, `AIMP`, `CAD` (Foobar2000 / MusicBee) |
| `ScrollMouseIncrement` | `0.1` | Wheel resize step for companion skins |
| `TextColor` | `255,255,255` | Text color for Clock, Weather, Player and Recycle Bin (R,G,B) |
| `ButtonColor` | `250,126,0` | Player buttons and Recycle Bin icon tint (R,G,B) |

## Hardware notes

### Self mode (default)

| Reading | Source in Self mode | If it shows `--` |
|---|---|---|
| CPU usage, RAM, storage | Rainmeter built-ins (`CPU`, `PhysicalMemory`, `FreeDiskSpace`) | Should always work; check `Drive=` for storage |
| CPU temperature | `Thermal Zone Information` → `Temperature`, `CpuZone` (`\_TZ.CPUZ`), falling back to the hottest zone; Kelvin converted to °C | Switch to HWiNFO fallback (`CPU Package` / `Core Max`) |
| GPU total load | `GPU Engine` → `Utilization Percentage` (all engines) | Requires Windows 10/11 GPU Engine counters |
| dGPU load / temperature | `NVIDIA GPU` → `% GPU Usage` / `Temperature C` | NVIDIA only; other dGPUs use HWiNFO fallback |
| iGPU load | Total `GPU Engine` load minus dGPU share, clamped 0–100 % | Use HWiNFO fallback (`GPU Total Usage`) |
| iGPU temperature | `Thermal Zone Information` → `Temperature`, `GpuIGfxZone` (`\_TZ.GFXZ`), Kelvin converted to °C | Use HWiNFO fallback (`GPU Core Temperature`) |

Self mode was developed and tested on an **Intel Core i7-11850H + Intel UHD Graphics + NVIDIA T1200 Laptop** system. Laptop firmware and some CPUs/GPUs do not expose thermal zones or NVIDIA performance counters; if a reading stays `--`, that is exactly what the HWiNFO fallback is for. You can point `CpuZone` or `GpuIGfxZone` at a different Thermal Zone Information instance if your machine names its zones differently.

### HWiNFO fallback labels

HWiNFO labels vary by hardware. These are the defaults and typical alternatives:

| Hardware | Temperature label | Load label |
|---|---|---|
| Intel CPU | `CPU Package` / `Core Max` | n/a |
| NVIDIA GPU | `GPU Temperature` / `GPU Core Temperature` | `GPU Core Load` / `GPU Total Usage` |
| Intel iGPU | `GPU Core Temperature` | `GPU Total Usage` |
| AMD CPU | `CPU (Tctl/Tdie)` *(unverified)* | n/a |
| AMD GPU | `GPU Temperature` *(unverified)* | `GPU Utilization` *(unverified)* |

For AMD GPUs, also add a matching word (for example `Radeon`) to `HwIGpuSensor` or `HwDGpuSensor` if the sensor name does not contain the default filters. **Got a setup that needs different labels? A pull request adding a row to this table is very welcome.**

## Troubleshooting

**Debug readout:** set `Hidden=0` on `[mtDebug]` at the bottom of `Minima.ini` and refresh. It prints the selected mode, the active GPU choice, raw script/native readings and all ten HWiNFO slots. (Note: Rainmeter stringifies `UsageMonitor` section variables as option/instance names such as `Total`, `Count` or `\_TZ.CPUZ`; the paired script/native numbers next to them are the actual readings.)

| Symptom | Likely cause and fix |
|---|---|
| A CPU/GPU reading shows `--` in Self mode | Windows does not expose that counter or thermal zone on your hardware. Open Minima Settings and switch to **HWiNFO fallback**, then follow the guide above |
| Everything shows `--` in HWiNFO mode | HWiNFO is not running, no readings are flagged with **Report value in Gadget**, or the labels changed. Check `HKCU\Software\HWiNFO64\VSB`; compare the debug slots with the `Hw*` variables |
| GPU temperature `--` on a laptop | Normal while the dGPU sleeps (it reports 0 °C). It appears when the dGPU wakes |
| Tag flips between iGPU and dGPU | Raise `GpuThreshold` to 8–10 |
| Weather is blank or the log shows a fetch error | Weather needs internet access. Check your `Location` code at weather.codes, refresh, and make sure `wxdata.weather.com` is reachable (a fetch error such as `ErrorCode=12029` means the connection could not be established) |
| Player is blank or controls do nothing | Pick the player you actually use in Minima Settings and start that player. Foobar2000 and MusicBee use the CAD (CD Art Display) option |
| Settings changes did not stick | Confirm `Settings\Settings.ini` and `@Resources\Variables.inc` are not read-only, then **Refresh all**. Settings writes the file automatically |
| Fonts look generic | Keep the `@Resources\Fonts` folder next to the skins and choose **Refresh all** |
| Resize does nothing | Scroll with the cursor over the skin. Minima and the companion skins write `Scale` to `Variables.inc`, so the skin folder must be writable |

## How it works

```mermaid
flowchart LR
  subgraph SELF["Self mode (default)"]
    W["Windows performance counters<br/>Thermal Zone · GPU Engine · NVIDIA GPU"] --> U["Rainmeter UsageMonitor"]
    B["Rainmeter built-ins<br/>CPU · PhysicalMemory · FreeDiskSpace"] --> L["sensors.lua<br/>read · pick GPU · clamp"]
    U --> L
  end
  subgraph HWF["HWiNFO fallback (optional)"]
    H["HWiNFO64 Sensors"] -->|Report value in Gadget| R[("Registry<br/>HWiNFO64 / VSB")] --> L
  end
  L --> M["Minima meters<br/>CPU · RAM · GPU · Storage"]
```

- **Self mode:** `UsageMonitor` reads Windows performance counters on their own background threads; Rainmeter's built-in measures handle CPU, RAM and storage. No helper executable or external monitoring app is involved, and Minima adds no new plugins.
- **HWiNFO fallback:** each flagged reading becomes a `Label / Sensor / Value` triple in the registry. `sensors.lua` finds the desired reading by label, filters by sensor name so the iGPU and dGPU can share labels, and returns clean numbers to the meters.
- **`sensors.lua` modes:** `Read` returns either the native measure or the HWiNFO slot depending on `MetricsMode`; `Active` decides which GPU is in use; `Pick` chooses the active GPU's load/temperature pair; `Manage` disables the source measures that the current mode does not need; `None` hosts the resize functions used by Minima's wheel and right-click menu.
- **Suite wiring:** every companion skin lives in its own subfolder under `Skins\Minima`, includes the shared `@Resources\Variables.inc`, `@Resources\Language\#Language#.inc` and bundled fonts, and opens `Minima\Settings` for customization.

<img src="assets/divider.svg" width="100%" alt="">

## Credits

- **Mond** by ApexXx-SenSei — visual language of the core monitor and the source of the suite's Clock, Player, Recycle Bin, Weather and Settings companion skins, adapted and rebranded for Minima 2.0 with attribution preserved.
- **RainRGB4** by Jeffrey Morley — color picker addon (`@Resources\Addons\RainRGB4.exe`), Copyright 2010/2011, released under Creative Commons Attribution-Non-Commercial-Share Alike 3.0. License/readme included at `@Resources\Addons\RainRGB4Readme.txt`.
- **Rainmeter** ([rainmeter.net](https://www.rainmeter.net/)) — skin engine and built-in measures.
- **HWiNFO** ([hwinfo.com](https://www.hwinfo.com/)) — optional sensor fallback.
- **Fonts:** Quicksand (SIL OFL), Anurati and Aquatico — bundled in `@Resources\Fonts` and loaded by Rainmeter; see their authors for license terms.
- **Weather data:** weather.com via the existing Mond Weather feed; location codes from [weather.codes](https://weather.codes/).

## License

[MIT](LICENSE) © ARIMANIUS
