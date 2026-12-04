# 03 — Build Linux (kernel HiSilicon + rootfs) untuk Hi3798MV100

> **Tidak ada image Armbian resmi.** Untuk EC6108V9 HiSilicon, kamu **membangun** kernel Linux +
> U‑Boot + rootfs. Contoh komunitas memakai **HiSTBLinux SDK** + rootfs **Ubuntu 16.04**; bisa
> disesuaikan. Lihat juga [docs/04-armbian.md](04-armbian.md).

## Ringkasan (berdasarkan `glinuz/hi3798mv100`, `lucamot/HiSTB`, Gitee; verifikasi per versi)

### Lingkungan build
- PC Linux; contoh komunitas: **Ubuntu 16.04 32‑bit VM** (atau VM/Docker + toolchain tepat;
  versi baru sering butuh patch). **ARMv7 armhf** (bukan aarch64).
- `git`, `gcc`, `make`, `flex`, `bison`, `bc`, `lzma`, `zlib1g-dev`, `libncurses5-dev`, dll.;
  SDK menyediakan `server_install.sh`; `qemu-arm-static` + `debootstrap` untuk rootfs.
- **SDK**: `HiSTBLinuxV100R005C00SPC041B020` (mis. dari `vendor/hi3798mv100/HiSTBLinuxV100R005C00SPC041B020`
  atau upstream `glinuz/hi3798mv100`). **Tidak di-re-lisensi di kit ini.**

### Langkah build kernel + U‑Boot (konsep; sesuaikan path/versi)
```bash
# 1) Clone SDK komunitas (atau dapatkan SDK resmi HiSilicon; verifikasi!)
git clone https://github.com/glinuz/hi3798mv100
cd hi3798mv100/HiSTBLinuxV100R005C00SPC041B020   # $SDK_path; atau vendor di kit ini

# 2) Pasang dependency (contoh komunitas)
sh server_install.sh                              # atau apt-get install gcc make gettext bison flex bc zlib1g-dev libncurses5-dev lzma

# 3) Konfigurasi hi3798mv100 (BACKUP defconfig dulu!)
cp source/kernel/linux-3.18.y/arch/arm/configs/hi3798mv100_defconfig /tmp/hi3798mv100_defconfig.bak   # path bisa linux-3.10.y; verifikasi
# contoh SDK:
cp configs/hi3798mv100/hi3798mdmo1g_hi3798mv100_cfg.mak ./cfg.mak    # sesuaikan 1g/2g, eMMC, board
source ./env.sh                                                        # environment SDK
make menuconfig                                                        # pilih target
# contoh defconfig komunitas: cp .../hi3798mv100_defconfig-0812 source/kernel/linux-3.18.y/arch/arm/configs/hi3798mv100_defconfig

# 4) Build
make build -j4 2>&1 | tee -a buildlog.txt
# atau kernel saja:
#   cd source/kernel/linux-3.18.y && make ARCH=arm hi3798mv100_defconfig && make ARCH=arm menuconfig && make ARCH=arm savedefconfig ...
#   make ARCH=arm ... ; cd $SDK_path && make linux

# 5) Output (contoh; verifikasi)
ls out/hi3798mv100
#   fastboot-burn.bin   -> U-Boot burn image (bootrom/flash)
#   bootargs.bin        -> U-Boot bootargs
#   hi_kernel.bin       -> Linux kernel
#   (+ partisi XML eMMC; + baseparam/pqparam/fastplay/logo/... tergantung build)
```
Lihat `scripts/02-build-histblinux.sh`, `scripts/03-build-kernel.sh`.

### Rootfs Ubuntu/Debian (armhf)
```bash
# contoh debootstrap (sesuaikan rilis; Ubuntu 16.04 contoh komunitas; pilih rilis yang cocok kernel vendor)
sudo debootstrap --arch=armhf --foreign xenial rootfs http://ports.ubuntu.com/ubuntu-ports
sudo cp /usr/bin/qemu-arm-static rootfs/usr/bin/
sudo chroot rootfs /debootstrap/debootstrap --second-stage
# pasang driver HiSilicon (video/WiFi) dari SDK/blob jika perlu; kernel vendor; modul; firmware
# atur /etc/fstab (eMMC/USB; root device sesuai bootargs), networking, ssh, user
```
Lihat `scripts/04-make-rootfs.sh`. **Rootfs harus cocok dengan kernel vendor & driver**; **tidak
ada jaminan semua hardware jalan.**

### Flash
Lihat [docs/05-flashing.md](05-flashing.md). Ringkas:
- **U‑Boot**: flash `fastboot-burn.bin` (atau `fastboot.bin`) ke `fastboot`.
- **bootargs**: `bootargs.bin` (root device, console serial `ttyAMA0`, baud 115200, rootfs lokasi;
  `mtdparts`/`blkdevparts`; `mem`; dll.; sesuaikan!).
- **kernel**: `hi_kernel.bin` ke `kernel` (atau lokasi yang ditunjuk bootargs; kadang `kernel` +
  `system`/rootfs terpisah).
- **rootfs**: tulis image ke `system`/`userdata`/USB/eMMC sesuai partisi & bootargs; **pakai XML
  partisi** yang benar (4G vs 8G!).
- **baseparam/pqparam/fastplay/logo/deviceinfo/recovery** sesuai XML; **backup original dulu**.

## Hardware acceleration & driver (honest)
- HiSilicon video decode (4K/H.265), GPU, WiFi, dll. bergantung pada **driver/blob proprietary
  HiSilicon** dari SDK; **tidak ada jaminan** mainline penuh. Sebagai **headless server** fitur
  ini tidak kritis. Sebagai **media center**, sering butuh vendor kernel + blob + setup khusus.
- Kernel vendor ~3.10/3.18: **tidak semua aplikasi Docker/kernel modern jalan**; tidak ada
  jaminan. *(Inferensi; belum diuji untuk unitmu.)*

## Antara "Linux jalan" vs "semua hardware jalan"
Mem-boot Linux & SSH ≠ video accel/WiFi/semua partisi. Validasi bertahap. Lihat checklist
[checklists/after-flash.md](../checklists/after-flash.md).
