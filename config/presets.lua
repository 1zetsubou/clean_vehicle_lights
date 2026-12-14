Config = Config or {}

-- Nilai fallback bawaan GTA V bila runtime client tidak mendukung GetVisualSettingFloat.
Config.FallbackDefaults = {
    ['misc.coronas.sizeScaleGlobal'] = 0.75,
    ['misc.coronas.intensityScaleGlobal'] = 0.50,
    ['car.headlights.fullbeam.CoronaSizeMult'] = 1.00,
    ['car.headlights.fullbeam.CoronaIntensityMult'] = 1.00,
    ['boat.corona.size'] = 4.00,
    ['boat.corona.intensity'] = 1.00,
    ['trafficLight.near.coronaSize'] = 1.50,
    ['trafficLight.near.coronaHDR'] = 10.00,
    ['car.headlight.day.emissive.on'] = 10.00,
    ['car.headlight.night.emissive.on'] = 10.00,
    ['car.taillight.day.emissive.on'] = 25.00,
    ['car.taillight.night.emissive.on'] = 25.00,
    ['car.brakelight.day.emissive.on'] = 30.00,
    ['car.brakelight.night.emissive.on'] = 30.00,
    ['car.reversinglight.day.emissive.on'] = 15.00,
    ['car.reversinglight.night.emissive.on'] = 15.00,
    ['car.indicator.day.emissive.on'] = 25.00,
    ['car.indicator.night.emissive.on'] = 25.00,
    ['car.defaultlight.day.emissive.on'] = 15.00,
    ['car.defaultlight.night.emissive.on'] = 15.00,
}

-- Daftar preset visualsettings.dat
-- Format tiap entri: { value = float, emissive = boolean? }
--   emissive = true mengikuti Config.PreserveHigherEmissive.
-- Catatan tuning: nilai siang (day) dibuat lebih tinggi dari malam (night) mengikuti tonemapping GTA V
-- agar tetap jelas di bawah matahari tanpa membuat LED blur/bleeding saat malam hari.
Config.Presets = {
    -- Titik corona sangat kecil agar strip LED tajam namun lampu jauh, kapal, traffic light, & sirine tetap terbaca.
    clean = {
        ['misc.coronas.sizeScaleGlobal'] = { value = 0.12 },
        ['misc.coronas.intensityScaleGlobal'] = { value = 0.30 },
        ['car.headlights.fullbeam.CoronaSizeMult'] = { value = 0.12 },
        ['car.headlights.fullbeam.CoronaIntensityMult'] = { value = 0.30 },
        ['boat.corona.size'] = { value = 0.55 },
        ['boat.corona.intensity'] = { value = 0.45 },
        ['trafficLight.near.coronaSize'] = { value = 1.80 },
        ['trafficLight.near.coronaHDR'] = { value = 12.00 },

        ['car.headlight.day.emissive.on'] = { value = 34.00, emissive = true },
        ['car.headlight.night.emissive.on'] = { value = 14.00, emissive = true },
        ['car.taillight.day.emissive.on'] = { value = 65.00, emissive = true },
        ['car.taillight.night.emissive.on'] = { value = 28.00, emissive = true },
        ['car.brakelight.day.emissive.on'] = { value = 160.00, emissive = true },
        ['car.brakelight.night.emissive.on'] = { value = 72.00, emissive = true },
        ['car.reversinglight.day.emissive.on'] = { value = 28.00, emissive = true },
        ['car.reversinglight.night.emissive.on'] = { value = 16.00, emissive = true },
        ['car.indicator.day.emissive.on'] = { value = 75.00, emissive = true },
        ['car.indicator.night.emissive.on'] = { value = 45.00, emissive = true },
        ['car.defaultlight.day.emissive.on'] = { value = 140.00, emissive = true },
        ['car.defaultlight.night.emissive.on'] = { value = 60.00, emissive = true },
    },

    -- Titik corona mati total (0.0); emisi siang/malam disetel agar LED tajam di malam hari & tetap tegas di siang hari.
    off = {
        ['misc.coronas.sizeScaleGlobal'] = { value = 0.0 },
        ['misc.coronas.intensityScaleGlobal'] = { value = 0.0 },
        ['car.headlights.fullbeam.CoronaSizeMult'] = { value = 0.0 },
        ['car.headlights.fullbeam.CoronaIntensityMult'] = { value = 0.0 },
        ['boat.corona.size'] = { value = 0.0 },
        ['boat.corona.intensity'] = { value = 0.0 },

        ['car.headlight.day.emissive.on'] = { value = 42.00, emissive = true },
        ['car.headlight.night.emissive.on'] = { value = 15.00, emissive = true },
        ['car.taillight.day.emissive.on'] = { value = 75.00, emissive = true },
        ['car.taillight.night.emissive.on'] = { value = 30.00, emissive = true },
        ['car.brakelight.day.emissive.on'] = { value = 185.00, emissive = true },
        ['car.brakelight.night.emissive.on'] = { value = 78.00, emissive = true },
        ['car.reversinglight.day.emissive.on'] = { value = 30.00, emissive = true },
        ['car.reversinglight.night.emissive.on'] = { value = 18.00, emissive = true },
        ['car.indicator.day.emissive.on'] = { value = 85.00, emissive = true },
        ['car.indicator.night.emissive.on'] = { value = 50.00, emissive = true },
        ['car.defaultlight.day.emissive.on'] = { value = 180.00, emissive = true },
        ['car.defaultlight.night.emissive.on'] = { value = 65.00, emissive = true },
    },

    -- Titik corona diperhalus (~40% ukuran) dengan nuansa semi-vanilla.
    subtle = {
        ['misc.coronas.sizeScaleGlobal'] = { value = 0.38 },
        ['misc.coronas.intensityScaleGlobal'] = { value = 0.55 },
        ['car.headlights.fullbeam.CoronaSizeMult'] = { value = 0.45 },
        ['car.headlights.fullbeam.CoronaIntensityMult'] = { value = 0.60 },
        ['boat.corona.size'] = { value = 1.40 },
        ['boat.corona.intensity'] = { value = 0.65 },
        ['trafficLight.near.coronaSize'] = { value = 1.60 },
        ['trafficLight.near.coronaHDR'] = { value = 10.50 },

        ['car.headlight.day.emissive.on'] = { value = 26.00, emissive = true },
        ['car.headlight.night.emissive.on'] = { value = 12.00, emissive = true },
        ['car.taillight.day.emissive.on'] = { value = 52.00, emissive = true },
        ['car.taillight.night.emissive.on'] = { value = 25.00, emissive = true },
        ['car.brakelight.day.emissive.on'] = { value = 130.00, emissive = true },
        ['car.brakelight.night.emissive.on'] = { value = 64.00, emissive = true },
        ['car.reversinglight.day.emissive.on'] = { value = 24.00, emissive = true },
        ['car.reversinglight.night.emissive.on'] = { value = 15.00, emissive = true },
        ['car.indicator.day.emissive.on'] = { value = 60.00, emissive = true },
        ['car.indicator.night.emissive.on'] = { value = 38.00, emissive = true },
        ['car.defaultlight.day.emissive.on'] = { value = 110.00, emissive = true },
        ['car.defaultlight.night.emissive.on'] = { value = 48.00, emissive = true },
    },
}
