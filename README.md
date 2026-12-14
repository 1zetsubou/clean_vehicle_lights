<div align="center">

# Clean Vehicle Lights

**Lightweight standalone FiveM resource that removes or refines blinding vehicle light coronas ("light dots") while balancing day/night LED emissives across all vanilla & addon vehicles.**

<p>
  <img src="https://img.shields.io/badge/FiveM-GTA5%20Cerulean-orange?style=for-the-badge&logo=fivem" alt="FiveM GTA5" />
  <img src="https://img.shields.io/badge/Framework-Standalone-2ea44f?style=for-the-badge" alt="Standalone" />
  <img src="https://img.shields.io/badge/Resmon-0.00%20ms-00b4d8?style=for-the-badge" alt="Resmon 0.00ms" />
  <img src="https://img.shields.io/badge/License-MIT-blue?style=for-the-badge" alt="MIT License" />
</p>

<p>
  <strong>🌐 Language:</strong>
  <a href="README.md"><strong>English (Default)</strong></a>
  &nbsp;•&nbsp;
  <a href="README.id.md">Bahasa Indonesia</a>
</p>

<p>
  <a href="#-preview">Preview</a> •
  <a href="#-features">Features</a> •
  <a href="#-compatibility">Compatibility</a> •
  <a href="#-presets">Presets</a> •
  <a href="#-installation">Installation</a> •
  <a href="#-configuration">Configuration</a> •
  <a href="#-exports">Exports</a>
</p>

</div>

---

> [!NOTE]
> **How it works:** GTA V renders vehicle lighting in three separate layers: **Emissive meshes** (LED bars, DRL strips, lenses), **Projected beams** (light cast onto the road), and **Coronas** (the harsh 2D circular glare dot). By tuning `visualsettings.dat` floats at runtime via `SetVisualSettingFloat`, this resource eliminates or scales down the corona dot while preserving razor-sharp LED strips and road illumination.

---

## 📸 Preview

| Addon & Vanilla Cars (`off` Preset — Night) | Watercraft / Boats (`off` Preset) |
| :---: | :---: |
| ![Addon and Vanilla Cars Preview](.github/assets/preview-cars.jpg) | ![Boat Lights Preview](.github/assets/preview-boat.png) |
| *Crisp LED bars and clean taillights with zero glaring dots while keeping road beam illumination intact.* | *Clean boat bow lights with zero oversized corona flare on water.* |

---

## ✨ Features

| Feature | Details |
| :--- | :--- |
| **100% Standalone** | Zero framework or library dependencies (no `qbx_core`, `qb-core`, `es_extended`, or `ox_lib` required). |
| **Vanilla & Addon Support** | Automatically applies to all GTA V / FiveM vanilla vehicles and any addon/mod vehicles without editing `.meta` files. |
| **All Vehicle Types** | Covers 4-wheelers (cars), 2-wheelers (motorcycles), and watercraft (boats via `boat.corona.*`). |
| **Uniform Multi-Client Sync** | Runs uniformly on every connected client (`Config.DefaultPreset`), ensuring consistent visuals across OneSync without entity state-bag overhead. |
| **0.00 ms Idle Resmon** | No `Wait(0)` per-frame loop and no server-side scripts. |
| **Smart Anti-Reset Recovery** | Automatically restores overrides after `playerSpawned`, character load, EMS revive, interior transitions, cutscenes, or third-party resets (`HasDrifted` sentinel check). |
| **Graphic Pack Safe** | Snapshots original client values before applying (`GetVisualSettingFloat` with safe GTA V fallbacks) and restores them on resource stop. `PreserveHigherEmissive` avoids dimming NVE/VisualV/RadianceV packs. |

---

## 🚘 Compatibility

| Category | Status | Notes |
| :--- | :---: | :--- |
| Vanilla GTA V / FiveM Vehicles | ✅ | Applies globally across all base & DLC builds. |
| Addon / Mod Cars & Bikes | ✅ | Zero per-vehicle config needed—works immediately on spawn. |
| Boats / Watercraft | ✅ | Dedicated `boat.corona.size` & `boat.corona.intensity` controls. |
| Emergency Sirens & Lightbars | ✅ | Compensated via `car.defaultlight.day/night.emissive.on` for clear daytime/nighttime visibility. |
| Custom Xenon / RGB Scripts | ✅ | Fully compatible with `SetVehicleXenonLightsCustomColor` and external lighting scripts. |
| Client Graphic Packs (NVE / VisualV) | ✅ | Higher client emissive values are preserved when `Config.PreserveHigherEmissive = true`. |

---

## 🎨 Presets

Configured in [`config/presets.lua`](config/presets.lua) and selected via `Config.DefaultPreset` in [`config/shared.lua`](config/shared.lua):

| Preset | Corona Scale (`sizeScaleGlobal`) | Corona Intensity | Daytime / Nighttime Balance | Best For |
| :--- | :---: | :---: | :--- | :--- |
| **`off`** *(Default)* | `0.0` | `0.0` | Boosted day emissives (`42` headlight, `75` taillight, `185` brake, `180` siren) + crisp night emissives (`15` / `30` / `78` / `65`). | Cleanest modern LED/DRL look with **zero** light dots. |
| **`clean`** | `0.12` | `0.30` | Subtle pinpoint glow (`0.12`), keeps faint traffic light & boat coronas (`0.55`). | Realistic projector shimmer while keeping LED strips sharp. |
| **`subtle`** | `0.38` | `0.55` | Reduced glare (`0.38`) with softer emissive balancing. | Semi-vanilla servers wanting toned-down stock coronas. |
| **`default`** | *Original* | *Original* | Restores the client's original snapshot values. | Disabling overrides or comparing before/after. |

---

## 📦 Installation

1. Download or clone this repository into your server resources folder (for example `resources/[standalone]/clean_vehicle_lights`).
2. Add the resource to your `server.cfg` (skip if you already `ensure [standalone]`):
   ```cfg
   ensure clean_vehicle_lights
   ```
3. Restart your server or run in the server console:
   ```text
   refresh
   ensure clean_vehicle_lights
   ```

---

## ⚙️ Configuration

Edit [`config/shared.lua`](config/shared.lua) to configure global behavior:

```lua
Config.DefaultPreset = 'off'          -- 'off' | 'clean' | 'subtle' | 'default'
Config.ReapplyIntervalMs = 0          -- Force periodic re-apply in ms (0 = disabled, uses event + watcher)
Config.StateCheckIntervalMs = 2000    -- Lightweight transition & drift check in ms (0.00ms resmon; 0 = off)
Config.PreserveHigherEmissive = true  -- Keep higher emissives from player graphic packs (NVE/VisualV)
```

| Option | Type | Default | Description |
| :--- | :---: | :---: | :--- |
| `DefaultPreset` | `string` | `'off'` | Active preset enforced for all players on session join. |
| `ReapplyIntervalMs` | `integer` | `0` | Interval (ms) to unconditionally re-apply settings. Leave `0` when using `StateCheckIntervalMs`. |
| `StateCheckIntervalMs` | `integer` | `2000` | Interval (ms) checking interior changes, cutscene exits, and 1-key `VisualSettingFloat` drift—only writes when a reset actually happened. |
| `PreserveHigherEmissive` | `boolean` | `true` | Prevents preset emissive values from lowering higher values already set by client graphic mods. |

---

## 🔌 Exports

Client exports remain available for integration with settings menus, cinematic/photo scripts, or admin tools:

```lua
-- Get the currently active preset name ('off', 'clean', 'subtle', 'default')
local active = exports.clean_vehicle_lights:GetActivePreset()

-- Temporarily switch preset on the local client (returns boolean)
local ok = exports.clean_vehicle_lights:SetPreset('clean')
```

---

## 🛠️ Technical Reference

<details>
<summary><strong>📖 Beginner's Guide to <code>config/presets.lua</code> Parameters</strong></summary>

Each line inside `Config.FallbackDefaults` and `Config.Presets` controls one specific lighting behavior in GTA V:

| Parameter | Plain-English Meaning |
| :--- | :--- |
| `misc.coronas.sizeScaleGlobal` | Overall size of all glowing light "dots" (cars, bikes, streetlights). `0.0` turns dots completely off. |
| `misc.coronas.intensityScaleGlobal` | Overall brightness of those glowing light dots. `0.0` removes their glare completely. |
| `car.headlights.fullbeam.CoronaSizeMult` | Extra dot size multiplier when turning on high-beams (full beams). |
| `car.headlights.fullbeam.CoronaIntensityMult` | Extra dot brightness multiplier when turning on high-beams. |
| `boat.corona.size` / `intensity` | Size and brightness of light dots specifically on boats/watercraft. |
| `trafficLight.near.coronaSize` / `HDR` | Size and glow strength of street traffic signals (active when global corona > `0.0`, e.g., `clean` / `subtle`). |
| `car.headlight.day/night.emissive.on` | Brightness of front headlight lenses and DRL strips during day and night. |
| `car.taillight.day/night.emissive.on` | Brightness of rear running taillights during day and night. |
| `car.brakelight.day/night.emissive.on` | Brightness of brake lights when braking (kept higher than taillights for clear visibility). |
| `car.reversinglight.day/night.emissive.on` | Brightness of white reverse lights when reversing. |
| `car.indicator.day/night.emissive.on` | Brightness of amber turn signals and hazard lights. |
| `car.defaultlight.day/night.emissive.on` | Brightness of emergency police/EMS lightbars, sirens, and auxiliary vehicle lights. |

</details>

<details>
<summary><strong>📁 Project Structure</strong></summary>

```text
clean_vehicle_lights/
├── .github/
│   └── assets/            # README preview screenshots (ignored by FiveM client streaming)
├── fxmanifest.lua         # Cerulean manifest (Lua 5.4 + OAL enabled, standalone)
├── README.md              # English documentation (Default)
├── README.id.md           # Indonesian documentation
├── LICENSE                # MIT License
├── config/
│   ├── shared.lua         # Active preset, watcher intervals, & graphic pack protection
│   └── presets.lua        # GTA V fallback defaults & preset definitions
└── client/
    ├── visuals.lua        # Snapshot, restore, sentinel drift check, & VisualSettingFloat engine
    └── main.lua           # Session lifecycle, recovery events, state watcher, & exports
```

</details>

<details>
<summary><strong>🔄 Anti-Reset Recovery Hooks</strong></summary>

`SetVisualSettingFloat` overrides can be flushed by GTA V during spawns, interior transitions, cutscenes, or timecycle changes. `clean_vehicle_lights` handles this automatically without spamming writes:

* **Passive Event Listeners:** `playerSpawned`, `QBCore:Client:OnPlayerLoaded`, `esx:playerLoaded`, `qbx_medical:client:playerRevived`, and `hospital:client:Revive` trigger a debounced `scheduleReapply(1500)`.
* **State & Drift Watcher (`StateCheckIntervalMs`):** Checks `GetInteriorFromEntity`, `IsCutscenePlaying`, and 1 sentinel key (`misc.coronas.sizeScaleGlobal`) every 2 seconds, re-applying only when a transition or drift is detected.
* **Clean Teardown:** `onResourceStop` restores every client's original snapshot values.

</details>

<details>
<summary><strong>🚗 Per-Model Addon Troubleshooting</strong></summary>

> [!TIP]
> If a specific addon vehicle still exhibits floating or misaligned headlight/taillight dummies while using `clean` or `subtle`, switch to `off` (`0.0` corona) **or** inspect that specific addon model's meta files:
> - Add `FLAG_RECESSED_HEADLIGHT_CORONAS` / `FLAG_RECESSED_TAILLIGHT_CORONAS` in its `vehicles.meta`, or
> - Point its `carvariations.meta` `<lightSettings>` to a custom `carcols.meta` entry with zeroed `<headLightCorona>` / `<tailLightCorona>` values.

</details>

---

## 📄 License

Released under the [MIT License](LICENSE) — Copyright © 2026 **Ryuukii**.
