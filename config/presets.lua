Config = Config or {}

-- Vanilla GTA V fallback values used ONLY if a client runtime does not support GetVisualSettingFloat.
-- You normally do NOT need to edit this table; edit Config.Presets below instead.
Config.FallbackDefaults = {
    -- Global light "dot" (corona) size & brightness across cars, bikes, streetlights, and world lights
    ['misc.coronas.sizeScaleGlobal'] = 0.75,              -- Overall size of all light dots (0.0 = completely off)
    ['misc.coronas.intensityScaleGlobal'] = 0.50,         -- Overall brightness of all light dots (0.0 = completely off)

    -- High-beam (full-beam) extra dot multiplier on cars & bikes
    ['car.headlights.fullbeam.CoronaSizeMult'] = 1.00,      -- High-beam dot size multiplier
    ['car.headlights.fullbeam.CoronaIntensityMult'] = 1.00, -- High-beam dot brightness multiplier

    -- Watercraft / boat navigation & bow light dots
    ['boat.corona.size'] = 4.00,                          -- Size of light dots on boats
    ['boat.corona.intensity'] = 1.00,                     -- Brightness of light dots on boats

    -- Street traffic light dots (used by 'clean' & 'subtle'; hidden when sizeScaleGlobal = 0.0)
    ['trafficLight.near.coronaSize'] = 1.50,              -- Traffic light dot size at close/medium range
    ['trafficLight.near.coronaHDR'] = 10.00,              -- Traffic light glow intensity

    -- Physical LED / lens glow ("emissive") — keeps light bars & housings visible without dots
    ['car.headlight.day.emissive.on'] = 10.00,            -- Front headlights & DRL strips (daytime)
    ['car.headlight.night.emissive.on'] = 10.00,          -- Front headlights & DRL strips (nighttime)
    ['car.taillight.day.emissive.on'] = 25.00,            -- Rear running taillights (daytime)
    ['car.taillight.night.emissive.on'] = 25.00,          -- Rear running taillights (nighttime)
    ['car.brakelight.day.emissive.on'] = 30.00,           -- Brake lights when pressing brake (daytime)
    ['car.brakelight.night.emissive.on'] = 30.00,         -- Brake lights when pressing brake (nighttime)
    ['car.reversinglight.day.emissive.on'] = 15.00,       -- White reverse lights (daytime)
    ['car.reversinglight.night.emissive.on'] = 15.00,     -- White reverse lights (nighttime)
    ['car.indicator.day.emissive.on'] = 25.00,            -- Turn signals & hazard lights (daytime)
    ['car.indicator.night.emissive.on'] = 25.00,          -- Turn signals & hazard lights (nighttime)
    ['car.defaultlight.day.emissive.on'] = 15.00,         -- Emergency police/EMS lightbars & extra lights (daytime)
    ['car.defaultlight.night.emissive.on'] = 15.00,       -- Emergency police/EMS lightbars & extra lights (nighttime)
}

-- Preset definitions for visualsettings.dat overrides.
-- Entry format: { value = float, emissive = boolean? }
--   emissive = true respects Config.PreserveHigherEmissive.
-- Tuning note: Daytime values are intentionally higher than nighttime values to match GTA V's
-- sunlight auto-exposure, keeping lights readable at noon without causing LED bloom/bleed at night.
Config.Presets = {
    -- Tiny pinpoint corona (0.12) so LED bars stay sharp while traffic lights, high beams, & boats keep subtle glow.
    clean = {
        -- Corona ("light dot") controls
        ['misc.coronas.sizeScaleGlobal'] = { value = 0.12 },
        ['misc.coronas.intensityScaleGlobal'] = { value = 0.30 },
        ['car.headlights.fullbeam.CoronaSizeMult'] = { value = 0.12 },
        ['car.headlights.fullbeam.CoronaIntensityMult'] = { value = 0.30 },
        ['boat.corona.size'] = { value = 0.55 },
        ['boat.corona.intensity'] = { value = 0.45 },
        ['trafficLight.near.coronaSize'] = { value = 1.80 },
        ['trafficLight.near.coronaHDR'] = { value = 12.00 },

        -- Physical LED / lens brightness (Day vs Night)
        ['car.headlight.day.emissive.on'] = { value = 34.00, emissive = true },      -- Headlights & DRL (day)
        ['car.headlight.night.emissive.on'] = { value = 14.00, emissive = true },    -- Headlights & DRL (night)
        ['car.taillight.day.emissive.on'] = { value = 65.00, emissive = true },      -- Rear taillights (day)
        ['car.taillight.night.emissive.on'] = { value = 28.00, emissive = true },    -- Rear taillights (night)
        ['car.brakelight.day.emissive.on'] = { value = 160.00, emissive = true },    -- Brake lights (day)
        ['car.brakelight.night.emissive.on'] = { value = 72.00, emissive = true },   -- Brake lights (night)
        ['car.reversinglight.day.emissive.on'] = { value = 60.00, emissive = true }, -- Reverse lights (day)
        ['car.reversinglight.night.emissive.on'] = { value = 28.00, emissive = true },-- Reverse lights (night)
        ['car.indicator.day.emissive.on'] = { value = 75.00, emissive = true },      -- Turn signals (day)
        ['car.indicator.night.emissive.on'] = { value = 45.00, emissive = true },    -- Turn signals (night)
        ['car.defaultlight.day.emissive.on'] = { value = 140.00, emissive = true },  -- Emergency sirens / lightbars (day)
        ['car.defaultlight.night.emissive.on'] = { value = 60.00, emissive = true }, -- Emergency sirens / lightbars (night)
    },

    -- Zero coronas (0.0); balanced day/night emissives keep LEDs sharp at night and clearly lit in bright sun.
    off = {
        -- Corona ("light dot") controls — completely disabled
        ['misc.coronas.sizeScaleGlobal'] = { value = 0.0 },
        ['misc.coronas.intensityScaleGlobal'] = { value = 0.0 },
        ['car.headlights.fullbeam.CoronaSizeMult'] = { value = 0.0 },
        ['car.headlights.fullbeam.CoronaIntensityMult'] = { value = 0.0 },
        ['boat.corona.size'] = { value = 0.0 },
        ['boat.corona.intensity'] = { value = 0.0 },

        -- Physical LED / lens brightness (Day vs Night)
        ['car.headlight.day.emissive.on'] = { value = 42.00, emissive = true },      -- Headlights & DRL (day)
        ['car.headlight.night.emissive.on'] = { value = 15.00, emissive = true },    -- Headlights & DRL (night)
        ['car.taillight.day.emissive.on'] = { value = 75.00, emissive = true },      -- Rear taillights (day)
        ['car.taillight.night.emissive.on'] = { value = 30.00, emissive = true },    -- Rear taillights (night)
        ['car.brakelight.day.emissive.on'] = { value = 185.00, emissive = true },    -- Brake lights (day)
        ['car.brakelight.night.emissive.on'] = { value = 78.00, emissive = true },   -- Brake lights (night)
        ['car.reversinglight.day.emissive.on'] = { value = 70.00, emissive = true }, -- Reverse lights (day)
        ['car.reversinglight.night.emissive.on'] = { value = 32.00, emissive = true },-- Reverse lights (night)
        ['car.indicator.day.emissive.on'] = { value = 85.00, emissive = true },      -- Turn signals (day)
        ['car.indicator.night.emissive.on'] = { value = 50.00, emissive = true },    -- Turn signals (night)
        ['car.defaultlight.day.emissive.on'] = { value = 180.00, emissive = true },  -- Emergency sirens / lightbars (day)
        ['car.defaultlight.night.emissive.on'] = { value = 65.00, emissive = true }, -- Emergency sirens / lightbars (night)
    },

    -- Softened coronas (~40% scale) for a toned-down, semi-vanilla look.
    subtle = {
        -- Corona ("light dot") controls
        ['misc.coronas.sizeScaleGlobal'] = { value = 0.38 },
        ['misc.coronas.intensityScaleGlobal'] = { value = 0.55 },
        ['car.headlights.fullbeam.CoronaSizeMult'] = { value = 0.45 },
        ['car.headlights.fullbeam.CoronaIntensityMult'] = { value = 0.60 },
        ['boat.corona.size'] = { value = 1.40 },
        ['boat.corona.intensity'] = { value = 0.65 },
        ['trafficLight.near.coronaSize'] = { value = 1.60 },
        ['trafficLight.near.coronaHDR'] = { value = 10.50 },

        -- Physical LED / lens brightness (Day vs Night)
        ['car.headlight.day.emissive.on'] = { value = 26.00, emissive = true },      -- Headlights & DRL (day)
        ['car.headlight.night.emissive.on'] = { value = 12.00, emissive = true },    -- Headlights & DRL (night)
        ['car.taillight.day.emissive.on'] = { value = 52.00, emissive = true },      -- Rear taillights (day)
        ['car.taillight.night.emissive.on'] = { value = 25.00, emissive = true },    -- Rear taillights (night)
        ['car.brakelight.day.emissive.on'] = { value = 130.00, emissive = true },    -- Brake lights (day)
        ['car.brakelight.night.emissive.on'] = { value = 64.00, emissive = true },   -- Brake lights (night)
        ['car.reversinglight.day.emissive.on'] = { value = 48.00, emissive = true }, -- Reverse lights (day)
        ['car.reversinglight.night.emissive.on'] = { value = 24.00, emissive = true },-- Reverse lights (night)
        ['car.indicator.day.emissive.on'] = { value = 60.00, emissive = true },      -- Turn signals (day)
        ['car.indicator.night.emissive.on'] = { value = 38.00, emissive = true },    -- Turn signals (night)
        ['car.defaultlight.day.emissive.on'] = { value = 110.00, emissive = true },  -- Emergency sirens / lightbars (day)
        ['car.defaultlight.night.emissive.on'] = { value = 48.00, emissive = true }, -- Emergency sirens / lightbars (night)
    },
}
