# 00 — Hardware: varian, chipset, board, verifikasi

> **Aturan emas: jangan flash sebelum kamu tahu persis varian, chipset, board, RAM, storage,
> operator-lock, dan firmware original unitmu.** Nama "EC6108V9" saja tidak cukup.

## Nama model

- Kamu menulis **"E6108V9"**; model resminya kemungkinan besar **Huawei EC6108V9**.
- **FCC ID QISEC6108V9**, produk code **EC6108V9**, "Huawei STB", produksi ~2015.
- Di pasaran sering disebut "悦盒" (YueBox) / Android TV Box; dijual operator (China Telecom,
  Unicom, Mobile; Ooredoo; dll.); Android 4.4.2 KitKat; 4K H.265; HDMI/AV; LAN; WiFi 802.11n;
  USB 2.0 ×2; microSD; SPDIF; 12V DC 1A.

## Varian (sangat penting — firmware tidak kompatibel antar suffix)

| Varian | Chipset | RAM | Storage | Catatan |
|---|---|---|---|---|
| **EC6108V9** | **HiSilicon Hi3798MV100** (kuad‑core **Cortex‑A7 ARMv7**, ~11000 DMIPS, GPU kuad‑core, 4K H.265); sebagian sumber **Hi3796MV100** — verifikasi | 1 GB DDR3 (ada sumber 2 GB) | 4 GB / 8 GB eMMC + microSD | Android 4.4.2; **board HD60**; perlu shorting **J16** / **J15+J16** untuk bootrom download; firmware khusus 4G/8G; sumber China menyebut risiko menengah |
| **EC6108V9A** | **Rockchip RK3128** (Cortex‑A7; ada 2‑core & 4‑core) | 1 GB DDR3 | 4 GB eMMC | Android 4.4/4.2.2; **1080p** (bukan 4K); 12V 1A; HDMI+AV; **rute Linux berbeda & umumnya lebih mudah karena Rockchip lebih didukung**; **firmware tidak bisa dicampur dengan EC6108V9** |
| **V93 / V94 / V97 / V9C / V9U** | Umumnya **HiSilicon Hi3798M** | — | — | Varian HiSilicon; **firmware tidak bisa ditukar antar suffix**; ada panduan USB crack/unlock komunitas |
| Lain | Realtek/Rockchip/HiSilicon lain pada klon | — | — | **Verifikasi!** Banyak klon "EC6108V9" dengan board/chip berbeda |

> Jangan menyimpulkan dari nama kotak. **Cek PCB, `/proc/cpuinfo`, `/proc/version`, props Android,
> dan log serial boot.**

## Cara verifikasi chipset & board

### Kalau unit masih Android & bisa ADB/root
```bash
adb shell cat /proc/cpuinfo            # cari "Hardware", "Processor", "model name", core count
adb shell cat /proc/version
adb shell getprop ro.board.platform    # mis. hi3798mv100 / rk3128 / ...
adb shell getprop ro.product.model     # EC6108V9 / EC6108V9A / ...
adb shell getprop ro.product.device
adb shell getprop ro.hardware
adb shell getprop ro.build.fingerprint # lihat operator/custom ROM
adb shell cat /proc/partitions         # lihat eMMC size
adb shell df -h
```
Lihat skrip: `scripts/verify-device.sh`.

### Kalau belum bisa masuk OS — pakai serial TTL
Sambung UART (lihat [hardware/serial-uart-pinout.md](../hardware/serial-uart-pinout.md)),
**115200 8N1**, matikan/aktifkan power, pantau log:
```
Bootrom start
Boot from eMMC
Starting fastboot ...
CPU: Hi3798Mv100        (atau lain; bandingkan!)
Boot Media: eMMC
DDR Size: 1GB           (atau 2GB)
Chip Size: ... Bytes
Fastboot 3.3.0 ...
```
(Contoh log dari proyek komunitas; **nama register/DDR bisa beda per board**.)

### Kalau Android tidak bisa dibuka
- **Recovery mode**: saat boot tekan kiri/kanan di remote, atau mati‑hidup cepat; atau force
  update USB.
- **Serial UART** adalah cara paling andal untuk lihat chipset & error; **siapkan sebelum flash**.

## Board & titik shorting (J16 / J15+J16)

- Board umum untuk EC6108V9 HiSilicon: **HD60**.
- Sumber komunitas menyebut:
  - **"shorting J16 to unlock bootrom"**, lalu power on + USB ke PC;
  - paket paksa flash **"J15J16 shorted"** / **"J16 short-circuit"**;
  - sumber lain menyebut **"short J15 + J16"** untuk forced flashing.
- **Titik ini bisa beda antar board revision!** Lihat silkscreen/PCB, **jangan shorting titik
  lain** (power/reset/eMMC/pin CPU). Lihat [hardware/shorting-points.md](../hardware/shorting-points.md).

## Firmware compatibility

- **Jangan campur firmware** lintas **suffix** (V9 vs V9A vs V9C…), **board revision**, **RAM
  size**, **storage size (4G/8G)**, **operator**, atau **chipset** (Hi3798MV100 vs Hi3796MV100 vs
  RK3128).
- **EC6108V9A (Rockchip) ≠ EC6108V9 (HiSilicon).** Tool & firmware berbeda total.
- Firmware **original unitmu** adalah satu‑satunya jaminan rollback penuh. **Backup sebelum
  flash** (lihat [docs/02-backup-and-unlock.md](02-backup-and-unlock.md)).
- Sumber komunitas & recovery **tidak dijamin** cocok; ada firmware "universal" komunitas, tapi
  **risiko & ketidakcocokan ada**.

## Provider lock / secure boot

- Unit operator sering **terkunci** ke operator (mis. Ooredoo; perlu gateway operator; kode unlock;
  pembersih operator). Perlu **unlock** sebelum custom firmware/Linux.
- Sebagian chip/board HiSilicon menerapkan **signature check** pada U-Boot/image; proyek komunitas
  menyebut perlu **bypass** pada chip tertentu (contoh komunitas untuk **EC6110T/HD96**, **bukan**
  otomatis EC6108V9/HD60). **Tidak bisa dijamin unitmu bisa di‑unlock.**
- Patuhi **ketentuan operator** & hukum setempat. Ini **bukan nasihat hukum**.

## Ringkasan "semua syarat hardware"
1. Unit **EC6108V9 HiSilicon** (bukan varian Rockchip EC6108V9A kalau kamu mau rute HiSilicon),
   **bukan** unit operator-locked yang tidak bisa di‑unlock.
2. **TTL‑USB 3.3V** + kabel + GND + shorting aman; **baud 115200**; PC; **serial siap**.
3. **PC Windows** untuk **HiTool/HiBurn** + PC Linux untuk **build**; USB; microSD/USB disk.
4. **Backup original** + **recovery siap**; bersedia **brick**; tidak ada garansi.
