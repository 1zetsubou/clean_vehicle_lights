Config = Config or {}

-- Preset aktif untuk seluruh pemain ('off' | 'clean' | 'subtle' | 'default').
Config.DefaultPreset = 'off'

-- Re-apply paksa berkala (ms). 0 = nonaktif (hemat penuh, mengandalkan event + StateCheckIntervalMs di bawah).
Config.ReapplyIntervalMs = 0

-- Deteksi otomatis ringan (ms) untuk memulihkan visual hanya ketika ada perpindahan interior,
-- cutscene selesai, atau nilai ter-reset oleh engine/script lain (tetap 0.00ms di resmon; 0 = nonaktif).
Config.StateCheckIntervalMs = 2000

-- Jika true, nilai emissive di preset tidak akan menurunkan nilai yang sudah lebih tinggi pada graphic pack pemain.
Config.PreserveHigherEmissive = true
