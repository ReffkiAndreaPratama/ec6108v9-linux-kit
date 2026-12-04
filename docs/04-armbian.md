# 04 — Armbian: status & cara build

## Fakta (dari sumber publik; bukan jaminan unitmu)

1. **Tidak ada image Armbian resmi** untuk Huawei **EC6108V9**. Daftar dukungan Armbian resmi
   umumnya **Amlogic/Allwinner/Rockchip** (mis. proyek komunitas `ophub/amlogic-s9xxx-armbian`
   menyebut Amlogic/Allwinner/Rockchip; **HiSilicon tidak dicantumkan**).
2. **HiSilicon Hi3798MV100 = ARMv7 32‑bit**, **kernel vendor ~3.10**; **bukan** aarch64/ARMv8
   mainline. Thread forum Armbian menyebut Hi3798MV100 "armv7 · ancient kernel 3.10 · **able to
   build the image from source code on Build‑Armbian**"; ada thread **"Armbian for HiSilicon
   Hi3798mv300"**; ada panduan komunitas **boot Armbian dari USB** untuk box Hi3798MV100. Ini
   **komunitas, bukan dukungan resmi**.
3. **Yang kamu dapat biasanya "Armbian‑style"/Ubuntu/Debian custom**, bukan unduh `.img` Armbian
   lalu flash. **Tidak ada jaminan.**

## Kalau kamu tetap mau "Armbian" pada EC6108V9

- **Board target**: `hi3798mv100`; **ARCH=arm**; **armhf**; **kernel vendor HiSTBLinux** (3.10/3.18
  tergantung SDK); **`make build`**; **Armbian build system** versi yang cocok (sering perlu patch;
  contoh thread memakai **ancient kernel 3.10**; **ARMv8/aarch64 image tidak cocok**).
- **SDK**: `HiSTBLinuxV100R005C00SPC041B020` (komunitas `glinuz/hi3798mv100`, `lucamot/HiSTB`;
  `vendor/`). **Tidak di-re-lisensi di kit ini.**
- **Boot dari USB** (opsi komunitas): siapkan USB dengan Armbian/Ubuntu armhf + kernel vendor +
  driver; atur bootargs; boot via U-Boot; **tidak selalu perlu tulis eMMC dulu**. Panduan komunitas
  untuk Hi3798MV100 ada; **verifikasi**.
- **Kernel vendor vs mainline**: tanpa blob HiSilicon, video/GPU/WiFi bisa tidak jalan; **tidak ada
  jaminan**.
- **Provider lock/secure boot**: tidak dijamin bisa di‑unlock.

## Varian Rockchip EC6108V9A (berbeda!)
Kalau unitmu **EC6108V9A (Rockchip RK3128)**, ini **bukan** rute HiSilicon. Rockchip lebih didukung
oleh Armbian/komunitas; image **tidak kompatibel** dengan EC6108V9. **Verifikasi chipset!** Lihat
docs/00-hardware.md. Firmware/kit ini fokus **HiSilicon Hi3798MV100** EC6108V9.

## Rekomendasi jujur
- **Kalau tujuan "Armbian Linux server" & belum punya unit ini:** **box Rockchip/Amlogic resmi
  Armbian lebih praktis.**
- **Kalau sudah punya EC6108V9 & siap oprek:** jalur komunitas (`glinuz`, `lucamot`, teasiu,
  panduan TTL+HiTool) + **build armhf** + **backup + recovery serial** + **unit cadangan**.
- **Jalur Android root** lebih aman kalau tidak benar‑benar butuh Linux.

Sumber: forum.armbian.com (Hi3798MV100/Hi3798mv300; single image RK+AML+AW armv8; "ancient kernel
3.10; build from source on Build‑Armbian"); ophub `amlogic-s9xxx-armbian`; docs.armbian.org;
`glinuz/hi3798mv100`; `lucamot/HiSTB`; panduan komunitas boot Armbian USB Hi3798MV100.
