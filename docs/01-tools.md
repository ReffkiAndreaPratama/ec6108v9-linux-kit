# 01 — Semua yang diperlukan (hardware + software + akses)

> "Kumpulin semua yang diperlukan, harus semua." Repo ini mengumpulkan **yang bisa dikumpulkan
> secara terbuka**. **Tool proprietary HiSilicon (HiTool/HiBurn), firmware Huawei original, dan
> hardware fisik tidak bisa disertakan di dalam repo** — daftar di bawah cara mendapatkannya.

## A. Hardware (fisik, tidak bisa ada di repo)

1. **STB Huawei EC6108V9** (verifikasi varian & board; lihat docs/00-hardware.md). **Unit cadangan
   / unit yang tidak mengganggu produksi** lebih aman.
2. **TTL‑to‑USB serial adapter 3.3V**: **CP2102**, **PL2303**, **FT232**, atau **CH340** (pilih
   model yang driver‑nya tersedia). **Logic 3.3V**, **bukan 5V**.
3. **Kabel jumper** female/female (atau tweezer). Sambung **GND↔GND**, **TX↔RX**, **RX↔TX**.
   **JANGAN sambung 5V/12V TTL ke pin STB**; **jangan shorting titik lain**.
4. **USB cable** (PC ↔ STB; kadang USB OTG/USB‑A ke microUSB tergantung board) untuk **bootrom
   download** / **force update** / `adb`.
5. **Shorting tool** (tweezer metal, kabel tipis) untuk **J16** / **J15+J16** *pada board HD60* —
   **verifikasi di PCB**. Lihat hardware/shorting-points.md.
6. **USB flash drive** + **microSD** (FAT32) untuk `upgrade/update.img`, boot Linux, backup.
7. **PC Windows** (untuk **HiTool v5.3.2** / **HiBurn**; driver serial + USB) **+ PC Linux**
   (Ubuntu 16.04 32‑bit dipakai contoh komunitas; versi baru butuh penyesuaian; atau VM/Docker);
   `qemu-arm-static`, `debootstrap`.
8. **Cadangan / listrik**: jangan cabut power saat flashing; **backup**; hindari listrik statis.

## B. Software & tool (beberapa TIDAK disertakan di repo)

### B.1 Tool flashing HiSilicon — **proprietary, TIDAK bundled**
- **HiTool v5.3.2** (Windows) — tool flashing resmi HiSilicon untuk Hi3798; sumber komunitas
  menyebut ini + TTL‑USB untuk EC6108V9/HD60. **Cari dari sumber HiSilicon komunitas tepercaya;
  verifikasi checksum; jangan pakai "crack".** Kami **tidak** menyertakan binary.
- **HiBurnTool** / **HiBurn** / **HiBurnTool_v3.1** (Windows) — varian tool; sebagian komunitas
  menyebut **bypass signature verification** pada **chip lain** (EC6110T/HD96), **tidak otomatis**
  berlaku EC6108V9. **Tidak bundled.**
- Catatan: **Jalur Android (root/custom ROM) sering tidak butuh HiTool**; cukup `adb`, `fastboot`,
  recovery, USB `update.img`. Lihat docs/07-android-root-alt.md.

### B.2 SDK Linux HiSilicon — **tidak di-re-lisensi di repo ini**
- **HiSTBLinux** SDK untuk **hi3798mv100**, mis. **`HiSTBLinuxV100R005C00SPC041B020`**.
- Sumber publik komunitas: **`glinuz/hi3798mv100`** (repo ini **menyertakan** SDK di dalamnya;
  lihat `vendor/`), **`lucamot/HiSTB`** (turunan), Gitee `yaoguai_x/hi3798mv100`.
- **Kernel vendor ~3.10 / 3.18**, **ARMv7 armhf**; output build: **`fastboot-burn.bin`**,
  **`bootargs.bin`**, **`hi_kernel.bin`**; partisi **XML eMMC**; **blob proprietary** untuk
  video/GPU/WiFi mungkin perlu dari SDK. **Kernel utama/mainline tidak dijamin.**

### B.3 Serial terminal
- `minicom`, `screen`, `picocom`, `cu`, atau **PuTTY** (Windows). **115200 8N1**; 3.3V.

### B.4 Build host
- `git`, `gcc`, `g++`, `make`, `flex`, `bison`, `bc`, `lzma`, `zlib1g-dev`, `libncurses5-dev`,
  `build-essential`, `python3`, `perl`, `wget`, `curl`, `cpio`, `rsync`, `kmod`, `gawk`, `sed`;
  `qemu-user-static` (`qemu-arm-static`), `binfmt-support`, `debootstrap`, `multistrap`/`qemu-debootstrap`;
  (contoh komunitas memakai **Ubuntu 16.04 32‑bit VM** + `sh server_install.sh`; ada juga
  `server_install.sh` di SDK). Lihat `scripts/02-build-histblinux.sh`, `scripts/04-make-rootfs.sh`.

### B.5 Android (jalur A)
- `adb`, `fastboot`, `scrcpy` (opsional), root tool komunitas, **recovery** komunitas, firmware
  **original/custom** komunitas, **kode unlock operator**; **backup** (`adb backup`, `nandroid`
  via recovery, `dd` eMMC kalau ada akses).

### B.6 Recovery / brick
- **Serial TTL + bootrom download + HiTool/HiBurn + backup + partisi XML + `fastboot.bin` +
  `recovery.img` + `bootargs.bin` + `baseparam.bin` + `pqparam` + `logo.img` + `fastplay` +
  `deviceinfo`.**
- **`teasiu/huawei-ec6108v9`** (GitHub) "4G version TTL serial flashing brick rescue"; salinan di
  `recovery/` & `vendor/`; **README upstream ringkas; lisensi tidak selalu jelas; risiko sendiri**.
- Original firmware **dari unitmu**; sumber operator/Huawei/forum tepercaya; **jangan pakai
  firmware yang tidak diketahui**.

## C. Akses, izin, keselamatan
- **Kepemilikan & izin**: unit yang kamu miliki; **patuhi ketentuan operator**; hukum setempat;
  **tidak mengubah perangkat yang bukan milikmu / tidak ada izin**. Bukan nasihat hukum.
- **Keamanan listrik**: TTL **3.3V**, **jangan 5V/12V**; GND benar; **power stabil**; jangan cabut
  power saat tulis; hindari pendek; buat dingin.
- **Reversibilitas**: **backup sebelum flash**; siapkan **recovery serial**; **jangan flashing
  kalau tidak siap brick**; pakai unit cadangan.
- **Kerahasiaan**: jangan bagikan firmware/backup yang mengandung **kunci/identitas operator**,
  **serial**, atau data pribadi; jangan commit ke repo publik. `firmware/` di-`.gitignore`.

## D. Matriks "harus semua?"
- **Untuk jalur Android root**: hardware + serial (opsional) + adb/fastboot + recovery + backup +
  firmware komunitas + unlock. **Tidak perlu HiTool** biasanya.
- **Untuk jalur Linux HiSilicon**: hardware + **TTL‑USB + shorting** + **HiTool/HiBurn** +
  **backup** + **SDK HiSTBLinux** + **build host** + **partisi XML** + **recovery** + **blob**
  (untuk fitur video/WiFi) + unlock. **Tidak ada image Armbian resmi.**
- **Yang TIDAK bisa disertakan di repo**: hardware fisik; **HiTool/HiBurn proprietary**; **firmware
  Huawei original**; **lisensi upstream** (vendor tidak di-re-lisensi); **kemampuan unlock unitmu**;
  **garansi**.

Lihat juga [docs/00-hardware.md](00-hardware.md), [docs/05-flashing.md](05-flashing.md),
[docs/06-recovery-brick.md](06-recovery-brick.md), [docs/09-references.md](09-references.md).
