# Minima 2.0 — Standalone Monitor + Mond Suite Design

## Intent

Minima should become a single, self-contained Rainmeter suite named **Minima**:

1. The system monitor collects its own metrics with Windows built-in measures and performance counters, with no CPU-Z, HWiNFO, or other app required. The default mode must be fast, efficient, and standalone.
2. HWiNFO remains available as an optional fallback for systems where native counters do not expose a reading. It is selected inside the Minima Settings skin, alongside an up-to-date HWiNFO setup guide.
3. All five Mond skins (Clock, Player, Recycle Bin, Weather, Settings) live in the same `Skins/Minima` package, rebranded and wired to `Minima` paths while preserving attribution.
4. Project documentation and the README are updated, and `assets/preview.svg` is replaced with a new animated SVG demo.

## Why

Minima previously depended on HWiNFO's registry export for temperatures and GPU load. That made a desktop widget require another application, its own configuration, and a shared-memory/registry export step. Windows exposes the needed data through built-in measurements and performance counters, and Rainmeter's built-in `UsageMonitor` measure is designed to read them efficiently on a dedicated thread per category. Keeping HWiNFO as an opt-in fallback covers hardware where Windows does not expose a sensor without forcing every user to install it.

## Goals

- Default `MetricsMode=Self` works with HWiNFO, CPU-Z, and other monitoring apps completely closed.
- Zero extra background processes or helper executables for Minima's own metrics.
- HWiNFO fallback works from the same UI and still matches the previous label/sensor matching behavior.
- One suite root config: `Skins/Minima/` contains `Minima.ini` plus `Clock`, `Player`, `Recycle Bin`, `Weather`, `Settings`, and one shared `@Resources` folder.
- Settings skin becomes "Minima Settings", includes native/HWiNFO mode controls and an up-to-date HWiNFO guide, and keeps the existing Mond customization features.
- README, metadata, in-skin labels, and new demo SVG consistently say Minima; Mond attribution stays visible.

## Non-goals

- No third-party monitoring app is bundled.
- No kernel driver or vendor SDK is shipped for deeper temperature sensors.
- The Mond Weather/Player functionality keeps its existing external data sources (internet / media player); this change ports and brands the skins, not their upstream services.
- No new Rainmeter plugins are introduced.

## Approaches Considered

### Metrics

1. **Native Windows counters through Rainmeter built-ins (chosen).**
   - CPU: `Measure=CPU`.
   - RAM: `PhysicalMemory` + `Calc`.
   - Storage: `FreeDiskSpace` + `Calc`.
   - CPU temperature: `UsageMonitor` on `Thermal Zone Information`, primary zone `\_TZ.CPUZ` with fallback to the hottest zone (`Index=1`), converted from Kelvin to Celsius.
   - GPU load: `UsageMonitor` on `GPU Engine` total utilization; NVIDIA dGPU load from `NVIDIA GPU` `% GPU Usage`; iGPU load computed as total minus dGPU load, clamped 0–100.
   - dGPU temperature: `UsageMonitor` on `NVIDIA GPU` `Temperature C`.
   - iGPU temperature: `UsageMonitor` on `Thermal Zone Information` configured zone `\_TZ.GFXZ`, converted from Kelvin to Celsius.
   - Lua keeps GPU selection, display formatting, and resizing; unused registry measures are disabled in Self mode and unused native measures are disabled in HWiNFO mode.
   - Trade-off: vendor-specific sensors that Windows does not publish show `--`; the user can switch to HWiNFO in Settings.

2. **Bundled PowerShell/C# helper process (rejected).**
   - More sensor coverage possible, but adds a background process, startup cost, AV friction, and duplicated data collection.

### Mond Integration

1. **One suite under `Skins/Minima` with a shared `@Resources` (chosen).**
   - `Minima.ini` stays the main monitor at the suite root.
   - Mond skins go under `Minima/Clock`, `Minima/Player`, `Minima/Recycle Bin`, `Minima/Weather`, `Minima/Settings`.
   - Local installed Mond files are the source (they include complete fonts and language files); paths and metadata are updated to Minima; shared variables merge into one `Variables.inc`.

2. **Keep Mond as a separate top-level config (rejected).**
   - Simpler file copy, but breaks the requested single package named Minima.

## Constraints

- Rainmeter 4.5+ compatibility (Rainmeter 5.0.3 available for verification on this machine); Windows 10/11 for `GPU Engine` counters.
- Config root name must be `Minima`.
- Shared variables must live in `Skins/Minima/@Resources/Variables.inc`.
- Default `MetricsMode=Self`; accepted values `Self` and `HWiNFO` (case-insensitive in Lua).
- Mond attribution and RainRGB4/font credits must remain in the README.
- No modifications that depend on HWiNFO running for Self mode.

## Design Details

### Metrics flow

```
Windows counters ──UsageMonitor──┐
Rainmeter built-ins (CPU/RAM/disk)├─> sensors.lua (mode, clamp, GPU pick) ─> Minima meters
HWiNFO registry (optional) ──────┘
```

- `MetricsMode=Self`: `Mode=Read` script measures read their `Native=` measure; `Mode=Active` uses `mGpuIExists` / `mGpuDExists` plus dGPU temperature/load threshold.
- `MetricsMode=HWiNFO`: `Mode=Read` script measures search `Label/Sensor/Value` registry slots exactly as before; `Mode=Active` uses old rule (`iGPU load missing` or awake dGPU at/above threshold).
- HWiNFO setup values remain configurable: `HwRegKey`, `HwSlots`, `HwCpuTempLabel`, `HwGpuLoadLabel`, `HwGpuTempLabel`, `HwIGpuSensor`, `HwDGpuSensor`, `GpuThreshold`.
- Native tuning values: `CpuZone`, `GpuIGfxZone`.
- Settings writes `MetricsMode` to `#@#Variables.inc` and refreshes all configs; Minima reads it at load/update.

### Settings skin

- Rebuilt/retitled as `MINIMA / SETTINGS`, 720px wide, with sectioned layout.
- New "SYSTEM MONITOR" section: current mode indicator, clickable `Built-in counters` and `HWiNFO fallback` buttons, and a concise up-to-date HWiNFO guide.
- Existing Mond controls kept: language + translate link, color pickers (RainRGB4), player selection, 12h/24h clock, Celsius/Fahrenheit, weather code + lookup link, close button.
- All config references point to `Minima\Settings`.

### Package layout

```
Skins/Minima/
  Minima.ini
  Clock/Clock.ini
  Player/Player.ini
  Recycle Bin/Recycle Bin.ini
  Weather/Weather.ini
  Settings/Settings.ini
  @Resources/
    Variables.inc
    Scripts/sensors.lua
    Fonts/{Anurati,Aquatico,Quicksand}.otf
    Language/{English,French,Serbian,YourLanguage}.inc
    WeatherIcons/*.png
    Addons/RainRGB4.exe + readme
    Empty.png, Full.png, Location.png, Next.png, Pause.png, Play.png, Previous.png
```

### Verification

- Static check: all `.ini` files exist, no active `Mond\` config references remain, `MetricsMode=Self` in Variables.inc, SVG parses as XML.
- Runtime: copy `Skins/Minima` into the local Rainmeter Skins folder, load Minima with HWiNFO stopped, verify no Rainmeter log errors and native readings populate (debug meter / screenshot).
- Switch to HWiNFO in Settings (or by editing Variables.inc), reload, verify registry values are used and mode persists.
- Load Clock, Player, Recycle Bin, Weather, Settings; check log for errors and settings writes work.
- Render/validate new `assets/preview.svg` (browser/headless screenshot if available).

## Remaining Builder Decisions

- Exact styling and coordinates of the redesigned Settings panel.
- Exact composition of the new animated SVG preview.
- Whether to keep a separate `TextColor`/`ButtonColor` palette for Mond skins while Minima keeps `Col*` variables (yes: preserves existing RainRGB behavior and Minima's multi-shade palette).
