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

---

## Kumpulan link lengkap (kalau tidak boleh disertakan binary/proprietary, pakai link ini)

Repo GitHub kit ini: **https://github.com/ReffkiAndreaPratama/ec6108v9-linux-kit**.
Kumpulan link berguna lengkap ada di **[LINKS.md](LINKS.md)**. Lisensi/proprietary ada di
**[LICENSES.md](LICENSES.md)** & **[NOTICE.md](NOTICE.md)**.

### Kit ini
- Kit repo: https://github.com/ReffkiAndreaPratama/ec6108v9-linux-kit
- `LINKS.md`, `LICENSES.md`, `NOTICE.md`, `docs/`, `checklists/`, `hardware/`, `tools/`, `scripts/`, `backup/`, `recovery/`, `vendor/`, `sdk/`, `secure-boot/`, `os/`, `firmware/`.

### Device & chipset
- FCC ID QISEC6108V9: https://fccid.io/QISEC6108V9
- Manual EC6108V9: https://www.manualslib.com/manual/1302633/Huawei-Ec6108v9.html
- Hi3798M V100 Brief Data Sheet: https://www.silicondevice.com/file.upload/images/Gid1563Pdf_Hi3798MV100.pdf
- histb-mainline EC6108V9C: https://histb-mainline.github.io/appendix/boards/ec6108v9c.html
- EC6108V9C Linux kernel (same SoC, not same board): https://github.com/loonpn/ec6108v9c-linux-kernel

### Full Linux / community SDK (no need Armbian)
- `docs/10-full-linux-no-armbian.md`, `docs/03-build-linux.md`, `sdk/README.md`, `sdk/PROPRIETARY-BLOBS.md`.
- **glinuz/hi3798mv100**: https://github.com/glinuz/hi3798mv100
- **lucamot/HiSTB**: https://github.com/lucamot/HiSTB
- **yuzhongbin/HiSTB**: https://github.com/yuzhongbin/HiSTB
- **QGB/hi3796mv100**: https://github.com/QGB/hi3796mv100
- **HiSTBLinuxV100R005C00SPC050**: https://github.com/tegzwn/HiSTBLinuxV100R005C00SPC050
- **HiSTBLinuxV100R005C00SPC060** (Gitee `lh736`): https://gitee.com/lh736/HiSTBLinuxV100R005C00SPC060
- **teasiu/huawei-ec6108v9**: https://github.com/teasiu/huawei-ec6108v9
- **HiNas histb.com**: https://www.histb.com ; https://www.histb.com/devices ; https://www.histb.com/docs/nas-skill/kernel ; https://www.histb.com/docs/tutorial-basics/usb-flash
- SDK `HiSTBLinuxV100R005C00SPC041B020`, `HiSTBLinuxV100R005C00SPC050`, `HiSTBLinuxV100R005C00SPC060`, `hi3798mv100_defconfig`, `hi3798mdmo1d`, `mdmo1g`, `HiSTB-doc`, `tools/windows/HiTool`, `tools/linux/ADVCA`.
- **Full SDK komunitas besar tidak ikut karena ukuran/lisensi; pakai `git submodule add ...`, clone upstream, atau `LINKS.md`. Tidak di-re-lisensi.**

### Tools (kalau tidak boleh disertakan, linknya di README)
- `tools/TOOLS.md`, `tools/HITOOL.md`, `tools/PROPRIETARY.md`, `hardware/serial-uart-pinout.md`, `hardware/shorting-points.md`, `partitions/`.
- **HiTool / HiBurn proprietary HiSilicon TIDAK disertakan.** Cari dari SDK `tools/windows/HiTool`, HiSilicon resmi, atau sumber komunitas tepercaya; **jangan pakai mirror tidak tepercaya; jangan crack; verifikasi checksum; no key.**
- HiSilicon docs: https://www.hisilicon.com ; https://docs.hisilicon.com
- HiBurn guide (proprietary, no copying): https://www.scribd.com/document/693094484/HiBurn-%E5%B7%A5%E5%85%B7%E4%BD%BF%E7%94%A8%E6%8C%87%E5%8D%97
- BurnTool guide (proprietary, no copying): https://docs.hisilicon.com/repos/fbb_burntool/zh-CN/master/tool/BurnTool%E5%B7%A5%E5%85%B7%20%E4%BD%BF%E7%94%A8%E6%8C%87%E5%8D%97.html
- `teasiu/huawei-ec6108v9` appendix tools upstream; appendix tidak disertakan.
- Community mirrors **tidak diverifikasi & tidak direkomendasikan**; no license; no checksum; no malware guarantee; no key.
- Open-source `OpenHisiIpCam/hiburn` (**MIT**, **not Huawei HiBurn**, not EC6108V9 proof, not bundled): https://github.com/OpenHisiIpCam/hiburn
- TTL-USB CP2102/PL2303/FT232/CH340, **3.3V**, GND, TX↔RX, 115200 8N1; `minicom`, `screen`, `picocom`, PuTTY; `adb`, `fastboot`, `mkbootargs`, `make_ext4fs`, `mkimage`, `debootstrap`, `qemu-arm-static`, `qemu-user-static`, `HiUSBurn`, Zadig (`zadig.akeo.ie`), `SP32SW`, `Zadig`, `HiLoader`, `HiReg`, `HiFastplay`, `HiDebugger`, `HiPro_USB`, `ToolPlatform`.
- **No auto-flashing in kit; no proprietary tool bundled; no key.**

### Backup & recovery
- `backup/README.md`, `docs/02-backup-and-unlock.md`, `docs/06-recovery-brick.md`, `checklists/before-flash.md`, `recovery/`, `partitions/`, `firmware/README.md`, `scripts/01-backup-android.sh`, `scripts/06-flash-precheck.sh`.
- `recovery/teasiu-huawei-ec6108v9/` + `vendor/huawei-ec6108v9/` (komunitas 4G; verbatim; no license; risk).
- `ec6108v9-4g-eMMC.xml`, `emmc_partitions.xml`, `fastboot.bin`, `bootargs.bin`, `recovery.img`, `deviceinfo`, `baseparam.bin`, `pqparam`, `fastplay`, `logo.img`, `fastboot-burn.bin`, `hi_kernel.bin`, `rootfs`, `update.zip`, `update.img`, `backup`, `nandroid`, `armbian-ddbr`.
- `armbian-ddbr` community: https://www.znds.com/tv-1250062-1-1.html
- **Original firmware/backup not bundled; backup own; no mixing; read-only `dd if=`; no auto `dd of=`.**

### Secure boot
- `secure-boot/README.md`, `sdk/PROPRIETARY-BLOBS.md`, `tools/PROPRIETARY.md`, `LICENSES.md`, `LINKS.md`.
- `kode secure boot` = source/config locations (`source/boot`, `source/security`, `source/tee`, `tools/linux/ADVCA`, `*_security_cfg.mak`, `*_tee_cfg.mak`, `*_apploader_cfg.mak`, `CFG_HI_*`, `otp_*`, `trustedcore`, `cipher`, `klad`, `plcipher`); **not keys.**
- DeepWiki note: https://deepwiki.com/lucamot/HiSTBLinuxV100R005C00SPC050/3.3-apploader-tee-and-security-configuration-variants
- **No secure boot key, no RSA key, no `otp` customer key, no `StbPrivData`, no `otpreadall` output, no signing key, no unlock key, no `otpwrite`, no `otp_burntoecurechipset`, no bypass, no secure-boot disabling, no high-secure `(CA)` guarantee.**
- **`otp_burntoecurechipset` irreversible; do not run. `otpwrite` one-way; do not run. `saveenv`, `mmc write`, `nand`, `mw`, `mm`, `dd of=...`, `fastboot flash` not blind.**

### OS & all
- `os/README.md`, `docs/04-armbian.md`, `docs/07-android-root-alt.md`, `docs/10-full-linux-no-armbian.md`.
- **Original Android 4.4.2**; custom Android komunitas; **full Linux no need Armbian**; Ubuntu/Debian armhf; HiNas; **optional Armbian**; CoreELEC; OpenWrt; recovery.
- Armbian: https://www.armbian.org ; https://docs.armbian.org ; `ophub/amlogic-s9xxx-armbian`; forum.armbian.com; **no official EC6108V9 image; not required.**
- CoreELEC: https://wiki.coreelec.org ; OpenWrt separate; **community not verified; no image; no guarantee.**
- **No OS image/firmware/proprietary/key bundled. No mixing. Own risk.**

### Lisensi / proprietary
`LICENSES.md`, `tools/PROPRIETARY.md`, `sdk/PROPRIETARY-BLOBS.md`, `NOTICE.md`. **Kit original MIT; upstream tidak di-re-lisensi; proprietary tidak disertakan; no key; no warranty.**
