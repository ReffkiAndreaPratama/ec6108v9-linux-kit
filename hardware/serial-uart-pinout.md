# Serial UART TTL 3.3V — pinout & kabel

> **3.3V logic. JANGAN 5V/12V.** Sambung GND. Serial adalah alat diagnostik & recovery terbaik.
> Pinout **bisa beda antar board revision!** Lihat silkscreen PCB & foto komunitas. **Verifikasi
> sebelum sambung.**

## Konversi
**TTL‑to‑USB serial adapter 3.3V**: **CP2102**, **PL2303**, **FT232**, **CH340**. Pasang driver OS.
Pastikan adapter **3.3V** (bukan hanya 5V). Kabel jumper female/female. **Jangan sambung pin 5V
atau 12V adapter ke STB.**

## Sambungan (typical)
```
PC USB ↔ TTL-USB adapter (3.3V)
Adapter GND  → STB GND            (GND–GND wajib)
Adapter TX   → STB RX             (TX adapter ke RX STB)
Adapter RX   → STB TX             (RX adapter ke TX STB)
Adapter VCC/5V → JANGAN disambung ke STB (cukup GND + RX/TX; power STB dari adaptor 12V sendiri)
```
Kalau tidak ada output: tukar TX/RX; pastikan GND; pastikan baud; pastikan STB power; coba tanpa
shorting dulu; port lain; tidak pakai hub.

## Setting serial
- **Baud 115200**; **8N1** (8 data, no parity, 1 stop); no flow control. (Fastboot U-Boot umumnya
  115200; console `ttyAMA0`.)
- **Terminal**: `minicom`, `screen`, `picocom`, `cu`, PuTTY.
```bash
screen /dev/ttyUSB0 115200           # Linux; keluar Ctrl-A k
minicom -D /dev/ttyUSB0 -b 115200
# Windows PuTTY: Serial, COMx, 115200, 8N1
```
- User `dialout` (Linux) untuk akses `/dev/ttyUSB0`; atau `sudo`.

## Log boot yang diharapkan (contoh komunitas; verifikasi)
```
Bootrom start
Boot from eMMC
Starting fastboot ...
CPU: Hi3798Mv100
Boot Media: eMMC
DDR Size: 1GB
...
Fastboot 3.3.0 ...
```
**Jangan menyimpulkan chipset selain dari log/PCB/`/proc/cpuinfo`.**

## Pin UART
- Cari label **TXD/RXD/GND** atau **UART0**; **J15/J16** pada HD60 adalah untuk **shorting bootrom**,
  **bukan** selalu pin UART; **jangan shorting UART**. Lihat hardware/shorting-points.md.
- **Hi3798MV100 UART0** typical `ttyAMA0`; pinout dari datasheet/SDK/PCB; contoh komunitas
  `hi3798mv100-ec6109.jpg`. **Verifikasi.**

## Keselamatan
3.3V; GND; no 5V/12V ke TTL; no shorting sembarang; power stabil; jangan cabut power saat flashing.
