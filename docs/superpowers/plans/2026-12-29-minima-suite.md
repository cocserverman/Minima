# Minima 2.0 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make Minima a standalone Rainmeter suite with native metrics by default, an optional HWiNFO fallback selectable from Settings, all Mond skins merged under the Minima name, updated docs, and a new animated SVG preview.

**Architecture:** Native metrics use Rainmeter built-in CPU/RAM/disk measures plus built-in `UsageMonitor` performance-counter measures; `sensors.lua` chooses native vs. HWiNFO registry values, picks the active GPU, formats text, and handles resize. Mond skins move under `Skins/Minima` with one shared `@Resources`.

**Tech Stack:** Rainmeter INI skins, LuaJIT (`sensors.lua`), Windows performance counters, SMIL SVG, PowerShell verification.

**Spec:** `docs/superpowers/specs/2026-12-29-minima-suite-design.md`

## Global Constraints

- Rainmeter 4.5+ syntax; verified locally with Rainmeter 5.0.3.
- Root config name: `Minima`; shared resources: `Skins/Minima/@Resources`.
- Default `MetricsMode=Self`; fallback value `MetricsMode=HWiNFO`.
- No external app or helper process for Self mode.
- Keep Mond/RainRGB4/font attribution and credits.
- Existing Mond customization features (language, colors, players, clock format, temperature unit, weather code) must keep working.

## Review Focus

- HWiNFO registry exists but HWiNFO is not running and stale values are present: Self mode must show native values, not stale registry values.
- Switching between Self and HWiNFO in Settings must persist across refresh and update all Minima readings.
- UsageMonitor categories missing on a machine (thermal/NVIDIA): skin must still load without Lua/runtime errors and show `--` for unavailable readings.
- Moving Mond skins must not leave any active `Mond\` config path or missing `@Resources` lookup.
- Settings write actions must point at `#@#Variables.inc` and refresh the suite after mode/color/language changes.

---

### Task 1: Merge shared resources and Mond skins into `Skins/Minima`

**Files:**
- Create: `Skins/Minima/Clock/Clock.ini`, `Skins/Minima/Player/Player.ini`, `Skins/Minima/Recycle Bin/Recycle Bin.ini`, `Skins/Minima/Weather/Weather.ini`, `Skins/Minima/Settings/Settings.ini`
- Create: `Skins/Minima/@Resources/{Fonts,Language,WeatherIcons,Addons}` and PNG assets from local Mond
- Modify: `Skins/Minima/@Resources/Variables.inc` (merge Mond variables + Minima variables + new metric defaults)

**Interfaces:**
- Produces config paths `Minima\Clock`, `Minima\Player`, `Minima\Recycle Bin`, `Minima\Weather`, `Minima\Settings`, all resolving `#@#` to `Skins/Minima/@Resources`.
- `Variables.inc` exports `MetricsMode=Self`, `CpuZone=\_TZ.CPUZ`, `GpuIGfxZone=\_TZ.GFXZ`, existing Minima vars, existing Mond vars.

- [ ] Copy Mond skin folders, `@Resources` fonts/icons/languages/addons, and shared PNGs from `C:\Users\Blaze\Documents\Rainmeter\Skins\Mond` into `Skins/Minima` without overwriting `Minima.ini` or `Scripts/sensors.lua`.
- [ ] Merge `@Resources/Variables.inc` into one file containing Minima layout/metrics/HWiNFO fallback vars and Mond vars (`Language`, `Location`, `Unit`, `ScrollMouseIncrement`, `Format`, `Hidden`, `Hidden2`, `Player`, `TextColor`, `ButtonColor`).
- [ ] In all five Mond `.ini` files: replace active `Mond\` config references with `Minima\`; fix Weather's `Lasix\Settings` reference to `Minima\Settings`; add/update `[Metadata]` with `Name=Minima ...`, version `2.0.0`, author credit; keep Mond's comment/attribution.
- [ ] Verify with PowerShell: every active reference to `Mond\`/`Lasix\` in `Skins/Minima` is gone (credits/comments allowed if clearly credit text; grep command should show none in actions), all `#@#` targets exist.

### Task 2: Implement native + HWiNFO-fallback metrics in `Minima.ini`, `sensors.lua`, `Variables.inc`

**Files:**
- Modify: `Skins/Minima/Minima.ini`
- Modify: `Skins/Minima/@Resources/Scripts/sensors.lua`
- Modify: `Skins/Minima/@Resources/Variables.inc`

**Interfaces:**
- Lua options:
  - `Mode=Read` supports `Native=<measure>`, `Slots`, `Labels`, `Sensor`, `Clamp`, optional `Fallback`.
  - `Mode=Active` supports `ILoad`, `DLoad`, `DTemp`, `IExists`, `DExists`, `Threshold`.
  - `Mode=Manage` supports `Slots`, `NativeMeasures` (comma-separated) — disables unused registry/native measures based on `MetricsMode`.
  - `Mode=Pick`, `Mode=None`, functions `Num()`, `Temp()`, `Tag()`, `ScaleBy()`, `ScaleTo()` keep existing contracts.
- Minima measures added: `mNativeCpuZone`, `mNativeCpuHot`, `mNativeCpuTempK`, `mNativeCpuTemp`, `mNativeGpuEngine`, `mNativeGpuDLoad`, `mNativeGpuDTemp`, `mNativeNvCount`, `mNativeGfxZone`, `mNativeGpuITemp`, `mNativeGpuILoad`, `mGpuIExists`, `mGpuDExists`.

- [ ] Rewrite Lua `metricsMode`, `readNative`, `readHwinfo`, `Mode=Read/Active/Pick/Manage` logic; keep `Temp()` returning `--` for `<=0` and `Num()` `--` for `<0`.
- [ ] Update `Minima.ini`: version/metadata/comments; keep HWiNFO slot measures; add built-in UsageMonitor/Calc measures above scripts; wire `mCPUTemp`, `mGPUiLoad`, `mGPUiTemp`, `mGPUdLoad`, `mGPUdTemp` to `Native=` and HWiNFO options; convert `mGPUActive` to `Mode=Active`; keep `mGPU`/`mGPUTemp` Pick; update `[mtDebug]` to show mode/native/HWiNFO raw values; add Settings context menu item.
- [ ] Test with Rainmeter running and HWiNFO stopped: refresh `Minima`; log has no errors; debug values show mode `self`, CPU temp ≈ Kelvin−273.15, iGPU load from GPU Engine, dGPU values from NVIDIA counters/0 sleeping.
- [ ] Edit `Variables.inc` `MetricsMode=HWiNFO`, refresh `Minima`; verify values switch to registry labels (e.g. CPU Package 65 C from registry) and no errors; reset `MetricsMode=Self`.

### Task 3: Rebuild `Settings.ini` as Minima Settings with mode switch and HWiNFO guide

**Files:**
- Modify: `Skins/Minima/Settings/Settings.ini`

**Interfaces:**
- Writes `MetricsMode` (`Self`/`HWiNFO`) to `#@#Variables.inc`, refreshes `*`.
- Preserves: Language input, translate link, TextColor/ButtonColor RainRGB actions, Player buttons, 12h/24h, C/F, weather Location + lookup, Close action `!DeactivateConfig "Minima\Settings" "Settings.ini"`.

- [ ] Rebuild layout at 720 wide with header `MINIMA / SETTINGS`, System Monitor section (mode buttons/current mode + HWiNFO setup guide), Clock/Colors/Language/Weather/Media controls, footer close.
- [ ] Verify Settings loads with no Rainmeter log errors; click-through logic check by inspecting actions and running Rainmeter log; screenshot Settings to confirm layout fits.
- [ ] Write test toggling MetricsMode via same `!WriteKeyValue` command then revert to Self.

### Task 4: Update docs, metadata, preview SVG

**Files:**
- Modify: `README.md`
- Modify: `assets/preview.svg`
- Modify: `assets/logo.svg` (version label V2.0 if present)
- Possibly add/update any docs under repo (none besides README currently; design/plan docs already added)

- [ ] Replace `assets/preview.svg` with animated SMIL demo showing native Minima monitor + suite skins (Clock/Weather/Player/Recycle Bin) and standalone/fallback messaging.
- [ ] Update `README.md`: standalone default, HWiNFO fallback + setup (mirrors Settings guide), bundled Mond skins, package layout, Settings usage, configuration variables, hardware notes/limitations, troubleshooting, how-it-works diagram, credits, fonts bundled, badges.
- [ ] Validate `assets/preview.svg` and `assets/logo.svg` parse as XML; render/check screenshot if headless browser available.
- [ ] Run final static check (no `Mond\` active refs, files present, default `MetricsMode=Self`) and runtime check with all skins loaded; restore Rainmeter state and clean temporary probe skin.

### Task 5: Final verification and commit

**Files:** all changed.
- [ ] Copy final `Skins/Minima` to local Rainmeter Skins folder, refresh all, load Minima and suite skins; check log.
- [ ] Capture screenshots (Minima Self, Settings) for sanity; confirm HWiNFO mode switch.
- [ ] `git status`/`git diff --stat`; commit with clear message.
