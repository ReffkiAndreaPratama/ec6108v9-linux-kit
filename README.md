# EC6108V9 Linux Kit (Huawei STB → Linux / "Armbian")

> **Jawaban singkat atas "Beneran bisa?"**
> **Secara teknis: ya, kemungkinan besar bisa.** Huawei **EC6108V9** adalah Android TV/IPTV STB
> berbasis **HiSilicon Hi3798MV100** (kuad‑core **Cortex‑A7 ARMv7**, 1‑2 GB RAM, 4‑8 GB eMMC,
> Android 4.4.2), dan komunitas sudah membangun **kernel Linux HiSilicon + rootfs Ubuntu/Debian**
> untuk unit ini; ada juga percobaan **Armbian build system** pada Hi3798MV100.
>
> **Tapi: tidak ada image Armbian resmi, tidak dijamin 100% untuk unitmu, dan salah langkah bisa
> membuat perangkat *brick*.** Baca [docs/99-risks-legal.md](docs/99-risks-legal.md) dan
> [docs/00-hardware.md](docs/00-hardware.md) sebelum flashing. Repo ini **mengumpulkan semua yang
> diperlukan secara terbuka** (dokumen, checklist, skrip, tool, referensi, recovery, paket
> komunitas) **tapi tidak bisa menyertakan tool proprietary HiSilicon (HiTool/HiBurn), firmware
> Huawei original, atau menjamin kompatibilitas unitmu.**

Nama model yang kamu tulis "**E6108V9**" kemungkinan besar salah ketik; model resminya **EC6108V9**
(FCC ID **QISEC6108V9**). Ada varian berbeda — **jangan campur firmware**. Lihat
[docs/00-hardware.md](docs/00-hardware.md).

---

## Status jujur (harus dibaca)

- **Tidak ada image Armbian resmi** untuk EC6108V9. Armbian secara resmi menargetkan board yang
  didukung (umumnya Amlogic/Allwinner/Rockchip). Untuk HiSilicon Hi3798MV100, kamu **membangun
  sendiri** (`armhf`, **kernel vendor HiSTBLinux ~3.10**, bukan mainline penuh) atau memakai proyek
  komunitas. Beberapa thread komunitas menyebut **Armbian bisa di-*build*** pada Hi3798MV100, tapi
  bukan dukungan resmi.
- **Chipset & varian harus diverifikasi.** Sumber berbeda‑beda: **HiSilicon Hi3798MV100** vs
  **Hi3796MV100**; varian **EC6108V9A pakai Rockchip RK3128**; varian V93/V94/V97/V9C/V9U pakai
  Hi3798M; board **HD60**; RAM 1GB vs 2GB; storage 4GB vs 8GB; **firmware tidak kompatibel antar
  suffix/board**. Cek `cat /proc/cpuinfo`, log serial, PCB. Lihat checklist.
- **Linux kernel vendor tua + driver proprietary.** Video 4K/H.265 & GPU sering butuh **blob
  HiSilicon**; tidak ada akselerasi hardware penuh di mainline. Sebagai **server/headless** peluang
  wajar; sebagai **media center penuh** lebih sulit. Android‑only app tidak jalan. *(Ini inferensi,
  belum diuji untuk unitmu.)*
- **Tool proprietary tidak disertakan.** **HiTool v5.3.2 / HiBurnTool / HiBurn** adalah tool
  HiSilicon (Windows); kami tidak bisa bundle/redistribusi. Sumber recovery komunitas disertakan
  **apa adanya** dari upstream; **lisensi tidak selalu jelas**, kami tidak mere‑lisensi.
- **Firmware original tidak disertakan.** Backup **dari unitmu sendiri**; untuk recovery pakai
  salinan komunitas **dengan risiko sendiri**. Jangan mencampur firmware lintas model/operator.
- **Provider lock / secure boot.** Unit operator (Ooredoo, China Telecom, dll.) bisa terkunci;
  perlu unlock. Sebagian chip/board menerapkan **signature check**; tidak bisa dijamin unitmu bisa
  di‑unlock. Ini bukan nasihat hukum; patuhi ketentuan operator & hukum setempat.

---

## Dua jalur

### Jalur A — Tetap Android, root + custom Android ROM (paling aman)
Tidak ganti OS. Lihat [docs/07-android-root-alt.md](docs/07-android-root-alt.md).
- Root; recovery mode; force update dari USB `upgrade/update.img`; custom firmware komunitas;
  pembersih operator; kode unlock komunitas (`6321`, `10010`, `131022` — **tidak dijamin**).
- Android 4.4 sangat tua; banyak aplikasi modern tidak jalan.

### Jalur B — Ganti OS ke Linux (Ubuntu/Debian; "Armbian"-style)
Butuh **TTL UART 3.3V + TTL‑USB + bootrom download + HiTool/HiBurn + SDK + backup**. Lihat
[docs/03-build-linux.md](docs/03-build-linux.md), [docs/04-armbian.md](docs/04-armbian.md),
[docs/05-flashing.md](docs/05-flashing.md), [docs/06-recovery-brick.md](docs/06-recovery-brick.md).

---

## Isi repo

```
ec6108v9-linux-kit/
├── README.md                 ← kamu di sini
├── LICENSE                   ← lisensi untuk konten kit ini (tidak mere-lisensi upstream/proprietary)
├── NOTICE.md                 ← hak cipta, upstream, proprietary, no-warranty
├── .gitignore
├── docs/
│   ├── 00-hardware.md        ← varian, chipset, board, verifikasi, jangan campur firmware
│   ├── 01-tools.md           ← semua yang harus disiapkan (hardware + software + akses)
│   ├── 02-backup-and-unlock.md
│   ├── 03-build-linux.md     ← kernel Linux HiSilicon + rootfs (HiSTBLinux SDK)
│   ├── 04-armbian.md         ← status Armbian + cara build + catatan ARMv7/3.10
│   ├── 05-flashing.md        ← HiTool/HiBurn, partisi, serial, shorting, backup
│   ├── 06-recovery-brick.md  ← de-brick, serial recovery, repo teasiu, restore
│   ├── 07-android-root-alt.md← jalur Android root/custom ROM (tidak ganti OS)
│   ├── 08-risks-legal.md     ← risiko, garansi, provider, kejujuran
│   └── 09-references.md      ← semua sumber
├── checklists/
│   ├── variant-check.md
│   ├── before-flash.md
│   └── after-flash.md
├── hardware/
│   ├── serial-uart-pinout.md ← TTL 3.3V, baud, kabel
│   └── shorting-points.md    ← J16 / J15+J16 pada HD60 (VERIFIKASI di PCB kamu!)
├── partitions/
│   ├── README.md
│   ├── ec6108v9-4g-eMMC.xml         ← salinan referensi dari upstream (4G/eMMC; verifikasi!)
│   └── ec6108v9-4g-eMMC.xml.template← template dengan placeholder
├── scripts/                  ← skrip bantu (dry-run/check/build/backup; tidak auto-flash)
├── tools/                    ← daftar tool + cara dapat (tidak bundle proprietary)
├── firmware/                 ← tempat backup original (KOSONG; .gitignore)
├── recovery/                 ← salinan recovery komunitas + catatan (dari teasiu; risiko sendiri)
└── vendor/                   ← salinan/submodule proyek komunitas upstream (lisensi upstream)
```

---

## Semua yang diperlukan (ringkasan lengkap di docs/01-tools.md)

**Hardware**
- STB Huawei **EC6108V9** (verifikasi varian & board; **bukan** varian Rockchip EC6108V9A kalau kamu
  ingin rute HiSilicon; firmware tidak kompatibel).
- **TTL‑to‑USB serial adapter 3.3V** (CP2102 / PL2303 / FT232 / CH340), kabel jumper; **jangan 5V**.
- Kabel **USB** ke PC; koneksi serial **GND–GND, TX↔RX**; **jangan sambung 5V/12V ke pin TTL**.
- Alat **shorting** (tweezer/ kabel tipis) untuk **J16 / J15+J16** *pada board HD60* — **verifikasi
  titiknya di PCB kamu**, jangan shorting sembarangan. Lihat hardware/shorting-points.md.
- (Opsional) USB flash drive untuk force update Android / boot Linux; microSD.
- PC **Windows** (untuk HiTool/HiBurn) + PC Linux (untuk build); VM juga bisa; **qemu-arm-static**
  untuk rootfs ARM; **debootstrap**; `git`, `gcc`, `make`, `flex`, `bison`, `bc`, `lzma`, dll.

**Software (tidak semua bisa disertakan di repo)**
- **HiTool v5.3.2** / **HiBurnTool** / **HiBurn** (HiSilicon, proprietary, Windows) — *tidak bundled*.
- **HiSTBLinux SDK** (mis. `HiSTBLinuxV100R005C00SPC041B020`) untuk hi3798mv100 — lihat vendor &
  upstream `glinuz/hi3798mv100` / `lucamot/HiSTB`; **tidak di-re-lisensi di sini**.
- Serial terminal (`minicom`, `screen`, `picocom`, PuTTY).
- Backup original firmware **dari unitmu** + partisi + `bootargs` + `baseparam` + `pqparam`.
- (Jalur Android) `adb`, `fastboot`, root tools, recovery komunitas; kode unlock operator.

**Akses & izin**
- Kontrol penuh atas unitmu; bersedia **risiko brick**; **garansi hangus**; patuhi **ketentuan
  operator** & hukum; **punya backup & jalur recovery serial** sebelum flashing.

---

## Mulai

```bash
# 1) Baca & ceklist
less docs/00-hardware.md
less checklists/variant-check.md
less checklists/before-flash.md

# 2) Verifikasi unit (kalau sudah bisa masuk Android/ADB atau serial)
bash scripts/verify-device.sh

# 3) Siapkan tool (docs/01-tools.md) & backup (docs/02-backup-and-unlock.md)
# 4) Pilih jalur A (Android) atau B (Linux)
# 5) Punya recovery siap: docs/06-recovery-brick.md + recovery/ + vendor/
```

---

## Kumpulkan semua & masukkan ke GitHub repo

Repo ini sudah `git init` + commit. **Kami tidak push ke akun GitHub kamu** (tidak ada akses/auth).
Untuk membuat repo GitHub & push, kamu sendiri yang menjalankan (lihat akhir pesan / blok bash).
Tool proprietary, firmware original, dan SDK besar **tidak** ikut di-push; vendor berlisensi upstream
tidak di-re-lisensi.

---

## Sumber / upstream

Lihat [docs/09-references.md](docs/09-references.md). Inti:
- `teasiu/huawei-ec6108v9` (recovery/brick TTL 4G) — salinan di `recovery/` & `vendor/`.
- `glinuz/hi3798mv100` (kernel + U-Boot + Ubuntu rootfs + **HiSTBLinux SDK**) — `vendor/`.
- `lucamot/HiSTB` (turunan; TTL + HiTool) — `vendor/`.
- XDA "Huawei EC6108v9 Custom ROM Installation"; forum Armbian (Hi3798MV100/Hi3798mv300); FCC QISEC6108V9.

**Tidak berafiliasi** dengan Huawei, HiSilicon, Armbian, operator, atau penulis upstream. **Tanpa
garansi.** Backup dulu; risiko di pundakmu.
