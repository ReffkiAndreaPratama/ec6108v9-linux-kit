# 05 — Flashing (HiTool/HiBurn, serial, shorting, partisi, backup)

> **Flashing bisa brick.** Lakukan setelah backup, variant check, recovery siap. **Jangan cabut
> power saat menulis.** Tool **HiTool/HiBurn proprietary tidak disertakan.**

## 1. Siapkan serial TTL (3.3V)
Lihat [hardware/serial-uart-pinout.md](../hardware/serial-uart-pinout.md).
- **3.3V logic**, **GND↔GND**, **TX↔RX**, **RX↔TX**, **JANGAN 5V/12V**.
- **115200 8N1**; terminal; verifikasi adapter driver; log boot dulu **tanpa shorting** untuk
  mengenali chipset.

## 2. Masuk bootrom download mode (HiSilicon)
Pada **EC6108V9 HiSilicon / board HD60**, sumber komunitas menyebut:
- **shorting J16** ("unlock bootrom") lalu **power on + USB ke PC**; atau
- **J15 + J16 shorted** / **J16 short-circuit** ("forced flashing"); atau
- paket komunitas **"J15J16 shorted"** / **"J16 short-circuit ... forced flashing"**.
- **Verifikasi titik di PCB kamu**; **jangan shorting titik lain**. Lepas shorting setelah masuk
  mode. Lihat hardware/shorting-points.md.
- Hubungkan **USB** (PC ↔ STB) sesuai instruksi tool; pasang **driver** Windows.

## 3. Tool flashing (proprietary, tidak bundled)
- **HiTool v5.3.2** (Windows) untuk **Hi3798**; sumber komunitas untuk EC6108V9/HD60. **Tidak
  disertakan.** Konfigurasi partisi via **XML**; pilih **file** per partisi; **`Sel="1"`** vs
  **`Sel="0"`**; sesuaikan path. Jangan "flash all" tanpa paham.
- **HiBurnTool** / **HiBurn** / **HiBurnTool_v3.1**: varian; sebagian komunitas menyebut
  **bypass signature verification** pada **chip lain** (EC6110T/HD96), **tidak otomatis**
  EC6108V9. **Tidak disertakan.**
- **Verifikasi checksum** tool & file; jangan pakai tool "crack" tidak tepercaya.

## 4. Partisi & file
Pakai **XML partisi eMMC** yang benar (**4G vs 8G**!; **HD60**; Hi3798MV100). Lihat
[partitions/README.md](../partitions/README.md). Contoh referensi upstream `ec6108v9-4g-eMMC.xml`
(**4G**; `SelectFile` path Windows harus disesuaikan!) disertakan; **template** disertakan. Backup
original **dulu**.

Partisi umum Hi3798 (nama/ukuran verifikasi di unitmu!):
```
fastboot(1M) bootargs(4M) recovery(16M) deviceinfo(1M) baseparam(4M) pqparam(4M) logo(4M)
fastplay(16M) misc(8M) factory(24M) kernel(12M) iptv_data(8M) backup(340M) cache(340M)
system(520M) userdata(-)   [contoh XML 4G; bisa beda 8G/board!]
```

## 5. Yang di-flash untuk Linux
- **U‑Boot** `fastboot-burn.bin` / `fastboot.bin` → `fastboot` (**hati‑hati!** U-Boot rusak = perlu
  serial recovery; tidak dijamin bisa restore).
- `bootargs.bin` → `bootargs` (console serial `ttyAMA0`, baud 115200, **root device**, rootfs,
  `mtdparts`, `mem`, dll.; **sesuaikan**).
- `hi_kernel.bin` → `kernel` (atau lokasi yang ditunjuk bootargs).
- **rootfs** image → `system`/`userdata`/USB/eMMC; **XML partisi**; **`baseparam`, `pqparam`,
  `fastplay`, `logo`, `deviceinfo`, `recovery`** sesuai; backup original.

## 6. Jalur Android (tidak perlu HiTool biasanya)
Recovery mode; **force update** USB `upgrade/update.img` (tekan **Home** saat boot); `adb`;
`fastboot`; custom recovery komunitas; firmware komunitas; unlock. **Jangan campur model.** Lihat
docs/07-android-root-alt.md.

## 7. Recovery komunitas (EC6108V9 HiSilicon, 4G)
`teasiu/huawei-ec6108v9` "4G版本 TTL刷砖文档和工具" (TTL serial brick rescue). Files: `fastboot.bin`,
`bootargs.bin`, `recovery.img`, `deviceinfo`, `baseparam.bin`, `pqparam`, `fastplay`, `logo.img`,
**`ec6108v9-4g-eMMC.xml`**; README ringkas; tools di appendix upstream. Salinan di
`recovery/teasiu-huawei-ec6108v9/` & `vendor/`. **Risiko sendiri; lisensi tidak selalu jelas; cocok
4G; verifikasi.**

## 8. Checklist
Lihat [checklists/before-flash.md](../checklists/before-flash.md) &
[docs/06-recovery-brick.md](06-recovery-brick.md).
