<div align="center">

# Clean Vehicle Lights

**Resource FiveM standalone yang ringan untuk menghilangkan atau memperhalus "titik" corona yang menyilaukan pada lampu kendaraan, sekaligus menyeimbangkan emissive LED siang/malam untuk seluruh kendaraan bawaan GTA maupun addon.**

<p>
  <img src="https://img.shields.io/badge/FiveM-GTA5%20Cerulean-orange?style=for-the-badge&logo=fivem" alt="FiveM GTA5" />
  <img src="https://img.shields.io/badge/Framework-Standalone-2ea44f?style=for-the-badge" alt="Standalone" />
  <img src="https://img.shields.io/badge/Resmon-0.00%20ms-00b4d8?style=for-the-badge" alt="Resmon 0.00ms" />
  <img src="https://img.shields.io/badge/License-MIT-blue?style=for-the-badge" alt="MIT License" />
</p>

<p>
  <strong>🌐 Bahasa:</strong>
  <a href="README.md">English (Default)</a>
  &nbsp;•&nbsp;
  <a href="README.id.md"><strong>Bahasa Indonesia</strong></a>
</p>

<p>
  <a href="#-preview">Preview</a> •
  <a href="#-fitur-utama">Fitur</a> •
  <a href="#-kompatibilitas">Kompatibilitas</a> •
  <a href="#-daftar-preset">Preset</a> •
  <a href="#-instalasi">Instalasi</a> •
  <a href="#-konfigurasi">Konfigurasi</a> •
  <a href="#-exports">Exports</a>
</p>

</div>

---

> [!NOTE]
> **Cara kerja:** GTA V merender lampu kendaraan dalam tiga lapisan terpisah: **Mesh emissive** (garis LED, strip DRL, mika lampu), **Sorot cahaya** (cahaya yang jatuh ke aspal), dan **Corona** (titik cahaya bulat 2D yang menyilaukan). Dengan mengatur nilai `visualsettings.dat` melalui `SetVisualSettingFloat`, resource ini mematikan atau mengecilkan titik corona sambil mempertahankan strip LED tetap tajam dan sorot jalan tetap normal.

---

## 📸 Preview

| Mobil Addon & Bawaan (Preset `off` — Malam) | Kapal / Boat (Preset `off`) |
| :---: | :---: |
| ![Preview Mobil Malam](.github/assets/preview-cars.jpg) | ![Preview Lampu Kapal](.github/assets/preview-boat.png) |
| *Strip LED dan lampu belakang tampil tajam tanpa titik silau, sementara sorot lampu ke jalan tetap terang.* | *Lampu haluan kapal tampil bersih di atas air tanpa pendar corona berlebih.* |

---

## ✨ Fitur Utama

| Fitur | Keterangan |
| :--- | :--- |
| **100% Standalone** | Tanpa ketergantungan framework atau library apa pun (tidak membutuhkan `qbx_core`, `qb-core`, `es_extended`, maupun `ox_lib`). |
| **Support Bawaan & Addon** | Berlaku otomatis untuk seluruh kendaraan bawaan GTA V / FiveM maupun kendaraan addon/mod tanpa edit file `.meta` satu per satu. |
| **Semua Jenis Kendaraan** | Mendukung kendaraan roda 4 (mobil), roda 2 (motor), dan kapal (`boat.corona.*`). |
| **Seragam di Semua Pemain** | Berjalan seragam pada setiap client (`Config.DefaultPreset`), sehingga visual tetap sama di seluruh pemain OneSync tanpa beban state-bag entitas. |
| **Resmon 0.00 ms** | Tidak memakai loop per-frame (`Wait(0)`) dan tidak memiliki beban server-side. |
| **Pemulihan Anti-Reset Pintar** | Memulihkan setting otomatis setelah `playerSpawned`, karakter selesai load, revive EMS, keluar/masuk interior, selesai cutscene, atau bila nilai ter-reset script lain (pengecekan sentinel `HasDrifted`). |
| **Aman bagi Graphic Pack** | Menyimpan snapshot nilai asli client sebelum diubah (`GetVisualSettingFloat` dengan fallback default GTA V) dan memulihkannya saat resource berhenti. `PreserveHigherEmissive` menjaga nilai emissive NVE/VisualV/RadianceV agar tidak turun. |

---

## 🚘 Kompatibilitas

| Kategori | Status | Catatan |
| :--- | :---: | :--- |
| Kendaraan Bawaan GTA V / FiveM | ✅ | Berlaku menyeluruh untuk seluruh kendaraan base & DLC. |
| Mobil & Motor Addon / Mod | ✅ | Tanpa konfigurasi per-model—langsung bekerja begitu kendaraan spawn. |
| Kapal / Watercraft | ✅ | Pengaturan khusus lewat `boat.corona.size` & `boat.corona.intensity`. |
| Sirine & Lightbar Darurat | ✅ | Dikompensasi lewat `car.defaultlight.day/night.emissive.on` agar tetap terang di siang maupun malam hari. |
| Script Xenon / RGB Kustom | ✅ | Kompatibel penuh dengan `SetVehicleXenonLightsCustomColor` dan script lampu eksternal lainnya. |
| Graphic Pack Client (NVE / VisualV) | ✅ | Nilai emissive yang lebih tinggi milik pemain dipertahankan saat `Config.PreserveHigherEmissive = true`. |

---

## 🎨 Daftar Preset

Dikonfigurasi di [`config/presets.lua`](config/presets.lua) dan dipilih melalui `Config.DefaultPreset` pada [`config/shared.lua`](config/shared.lua):

| Preset | Skala Corona (`sizeScaleGlobal`) | Intensitas Corona | Penyesuaian Emissive Siang / Malam | Cocok Untuk |
| :--- | :---: | :---: | :--- | :--- |
| **`off`** *(Default)* | `0.0` | `0.0` | Emissive siang ditingkatkan (`42` headlight, `75` taillight, `185` rem, `180` sirine) + malam tajam (`15` / `30` / `78` / `65`). | Tampilan strip LED/DRL paling bersih **tanpa titik corona sama sekali**. |
| **`clean`** | `0.12` | `0.30` | Pijar titik super tipis (`0.12`), menyisakan corona tipis untuk traffic light & kapal (`0.55`). | Kilau proyektor realistis namun strip LED tetap tajam. |
| **`subtle`** | `0.38` | `0.55` | Mengurangi silau (`0.38`) dengan penyeimbangan emissive ringan. | Server semi-vanilla yang hanya ingin meredam corona bawaan. |
| **`default`** | *Asli* | *Asli* | Mengembalikan nilai snapshot asli client. | Menonaktifkan override atau membandingkan before/after. |

---

## 📦 Instalasi

1. Unduh atau clone repository ini ke folder resources server Anda (misalnya `resources/[standalone]/clean_vehicle_lights`).
2. Tambahkan ke `server.cfg` Anda (lewati jika sudah menggunakan `ensure [standalone]`):
   ```cfg
   ensure clean_vehicle_lights
   ```
3. Restart server atau jalankan di console server:
   ```text
   refresh
   ensure clean_vehicle_lights
   ```

---

## ⚙️ Konfigurasi

Sesuaikan perilaku global di [`config/shared.lua`](config/shared.lua):

```lua
Config.DefaultPreset = 'off'          -- 'off' | 'clean' | 'subtle' | 'default'
Config.ReapplyIntervalMs = 0          -- Re-apply paksa berkala dalam ms (0 = nonaktif, memakai event + watcher)
Config.StateCheckIntervalMs = 2000    -- Deteksi transisi & drift ringan dalam ms (0.00ms resmon; 0 = nonaktif)
Config.PreserveHigherEmissive = true  -- Pertahankan nilai emissive lebih tinggi dari graphic pack pemain (NVE/VisualV)
```

| Opsi | Tipe | Default | Penjelasan |
| :--- | :---: | :---: | :--- |
| `DefaultPreset` | `string` | `'off'` | Preset aktif yang diterapkan ke seluruh pemain saat masuk sesi. |
| `ReapplyIntervalMs` | `integer` | `0` | Interval (ms) untuk menulis ulang setting secara paksa. Biarkan `0` saat memakai `StateCheckIntervalMs`. |
| `StateCheckIntervalMs` | `integer` | `2000` | Interval (ms) mengecek perpindahan interior, selesai cutscene, dan 1 key sentinel `VisualSettingFloat`—hanya menerapkan ulang jika benar-benar terjadi reset. |
| `PreserveHigherEmissive` | `boolean` | `true` | Mencegah nilai emissive preset menurunkan nilai yang sudah lebih tinggi dari mod grafis client. |

---

## 🔌 Exports

Client exports tersedia bila ingin dihubungkan dengan menu pengaturan, mode foto/cinematic, atau script admin lainnya:

```lua
-- Ambil nama preset yang sedang aktif ('off', 'clean', 'subtle', 'default')
local active = exports.clean_vehicle_lights:GetActivePreset()

-- Ubah preset sementara pada client lokal (mengembalikan boolean)
local ok = exports.clean_vehicle_lights:SetPreset('clean')
```

---

## 🛠️ Referensi Teknis

<details>
<summary><strong>📖 Panduan Parameter <code>config/presets.lua</code> untuk Pemula</strong></summary>

Penjelasan fungsi setiap baris pada `Config.FallbackDefaults` dan `Config.Presets`:

| Parameter | Arti Sederhana |
| :--- | :--- |
| `misc.coronas.sizeScaleGlobal` | Ukuran "titik" pendar lampu secara global (mobil, motor, lampu jalan). `0.0` = titik mati total. |
| `misc.coronas.intensityScaleGlobal` | Tingkat terang/silau dari titik lampu tersebut. `0.0` = tidak ada pendar titik sama sekali. |
| `car.headlights.fullbeam.CoronaSizeMult` | Pengali ukuran titik saat menyalakan lampu jauh (*high beam*). |
| `car.headlights.fullbeam.CoronaIntensityMult` | Pengali terang titik saat menyalakan lampu jauh (*high beam*). |
| `boat.corona.size` / `intensity` | Ukuran dan terang titik lampu khusus pada kapal. |
| `trafficLight.near.coronaSize` / `HDR` | Ukuran dan intensitas titik pada lampu lalu lintas (aktif saat skala global > `0.0`, seperti mode `clean` / `subtle`). |
| `car.headlight.day/night.emissive.on` | Terang mika lampu depan & strip DRL saat siang dan malam hari. |
| `car.taillight.day/night.emissive.on` | Terang lampu belakang normal saat siang dan malam hari. |
| `car.brakelight.day/night.emissive.on` | Terang lampu rem saat menginjak rem (dibuat lebih terang dari taillight agar kontras). |
| `car.reversinglight.day/night.emissive.on` | Terang lampu mundur berwarna putih saat gigi mundur. |
| `car.indicator.day/night.emissive.on` | Terang lampu sein dan hazard. |
| `car.defaultlight.day/night.emissive.on` | Terang lightbar/sirine polisi, EMS, dan lampu ekstra kendaraan. |

</details>

<details>
<summary><strong>📁 Struktur Folder</strong></summary>

```text
clean_vehicle_lights/
├── .github/
│   └── assets/            # Gambar preview README (tidak didownload client FiveM)
├── fxmanifest.lua         # Manifest Cerulean (Lua 5.4 + OAL aktif, standalone)
├── README.md              # Dokumentasi Bahasa Inggris (Default)
├── README.id.md           # Dokumentasi Bahasa Indonesia
├── LICENSE                # Lisensi MIT
├── config/
│   ├── shared.lua         # Preset aktif, interval watcher, & proteksi graphic pack
│   └── presets.lua        # Nilai fallback bawaan GTA V & daftar preset
└── client/
    ├── visuals.lua        # Snapshot, restore, cek sentinel drift, & mesin VisualSettingFloat
    └── main.lua           # Lifecycle sesi, event recovery, state watcher, & exports
```

</details>

<details>
<summary><strong>🔄 Mekanisme Anti-Reset</strong></summary>

Override `SetVisualSettingFloat` dapat ter-reset oleh GTA V saat respawn, transisi interior, cutscene, atau perubahan timecycle. `clean_vehicle_lights` menanganinya otomatis tanpa membebani performa:

* **Event Listener Pasif:** `playerSpawned`, `QBCore:Client:OnPlayerLoaded`, `esx:playerLoaded`, `qbx_medical:client:playerRevived`, dan `hospital:client:Revive` memicu `scheduleReapply(1500)` anti-spam.
* **State & Drift Watcher (`StateCheckIntervalMs`):** Mengecek `GetInteriorFromEntity`, `IsCutscenePlaying`, dan 1 key sentinel (`misc.coronas.sizeScaleGlobal`) setiap 2 detik, lalu hanya menerapkan ulang bila ada perubahan/reset.
* **Pemulihan Bersih:** `onResourceStop` mengembalikan seluruh nilai asli milik client dari snapshot awal.

</details>

<details>
<summary><strong>🚗 Penanganan Addon Bermasalah</strong></summary>

> [!TIP]
> Jika masih ada 1–2 mobil addon tertentu yang dummy lampunya melayang atau tidak sejajar saat memakai mode `clean` atau `subtle`, gunakan mode `off` (`0.0` corona) **atau** perbaiki file meta mobil addon tersebut:
> - Tambahkan `FLAG_RECESSED_HEADLIGHT_CORONAS` / `FLAG_RECESSED_TAILLIGHT_CORONAS` di `vehicles.meta`, atau
> - Arahkan `<lightSettings>` di `carvariations.meta` ke entri `carcols.meta` kustom dengan nilai `<headLightCorona>` / `<tailLightCorona>` bernilai `0.0`.

</details>

---

## 📄 Lisensi

Dirilis di bawah [Lisensi MIT](LICENSE) — Hak Cipta © 2026 **Ryuukii**.
