# Tools — daftar lengkap & cara dapat

> **Semua yang diperlukan, tapi yang proprietary/tool hardware tidak bisa disertakan di repo.**
> Verifikasi sumber & checksum. Jangan pakai "crack". Tidak berafiliasi.

## 1. Hardware tools (fisik)
- **TTL‑to‑USB serial adapter 3.3V**: **CP2102**, **PL2303**, **FT232**, **CH340**; kabel jumper;
  **3.3V**, GND, no 5V/12V; driver OS.
- **USB cable**; **Windows PC + driver** (HiTool); **PC Linux** (build); **USB flash**; **microSD**;
  **shorting tool**; **power 12V** STB stabil; unit cadangan.

## 2. Flashing tool (HiSilicon) — **proprietary, TIDAK bundled**
- **HiTool v5.3.2** (Windows) — Hi3798; EC6108V9/HD60; XML partisi; TTL+USB; source komunitas
  tepercaya; checksum; *tidak disertakan*.
- **HiBurnTool** / **HiBurn** / **HiBurnTool_v3.1** (Windows) — varian; **bypass signature
  verification** disebut pada **chip lain**; *tidak disertakan*; verifikasi.
- **Driver serial/USB** Windows/Linux. **Jangan pakai tool tidak tepercaya.**
- **Jalur Android** sering tidak butuh HiTool: `adb`, `fastboot`, recovery, USB `update.img`.

## 3. Serial terminal
`minicom`, `screen`, `picocom`, `cu`, PuTTY. 115200 8N1. Lihat hardware/serial-uart-pinout.md.

## 4. Build host (Linux)
`git`, `gcc`, `g++`, `make`, `flex`, `bison`, `bc`, `lzma`, `zlib1g-dev`, `libncurses5-dev`,
`build-essential`, `python3`, `perl`, `wget`, `curl`, `cpio`, `rsync`, `kmod`, `gawk`, `sed`;
`qemu-user-static` (`qemu-arm-static`), `binfmt-support`, `debootstrap`, `multistrap`,
`qemu-debootstrap`. Contoh komunitas: **Ubuntu 16.04 32‑bit VM** + `sh server_install.sh`; ada juga
**Docker**. **ARMv7 armhf**, **kernel vendor ~3.10/3.18**, **tidak mainline penuh**.

## 5. SDK — **tidak di-re-lisensi di kit ini**
- **HiSTBLinux** `HiSTBLinuxV100R005C00SPC041B020` (hi3798mv100/mv200); output `fastboot-burn.bin`,
  `bootargs.bin`, `hi_kernel.bin`; `server_install.sh`; `configs/hi3798mv100/...`; `emmc_partitions.xml`;
  `hi3798mv100_defconfig`; **blob proprietary** untuk video/GPU/WiFi mungkin perlu.
- Sumber publik komunitas `glinuz/hi3798mv100`, `lucamot/HiSTB` (`vendor/`); Gitee; **tidak
  di-re-lisensi di kit ini**; hormati upstream; **tidak ada jaminan**.

## 6. Recovery komunitas (EC6108V9 HiSilicon, 4G)
- **`teasiu/huawei-ec6108v9`** "4G版本 TTL刷砖文档和工具"; TTL; files `fastboot.bin`,`bootargs.bin`,
  `recovery.img`,`deviceinfo`,`baseparam.bin`,`pqparam`,`fastplay`,`logo.img`,**`ec6108v9-4g-eMMC.xml`**;
  appendix tools upstream; **lisensi tidak selalu jelas; risiko sendiri**; salinan di `recovery/`.
- **HiTool** dari upstream appendix / sumber HiSilicon tepercaya (**tidak bundled**).

## 7. Android tools & komunitas
`adb`, `fastboot`, `scrcpy`, recovery komunitas, root tool komunitas, **custom Android firmware
komunitas** ("Night Firmware", Dangbei, universal, pembersih operator), **kode unlock operator**
(`6321`,`10010`,`131022` tidak dijamin), backup (`adb backup`, nandroid, `dd` read‑only). **Tidak
resmi; risiko; tidak dijamin; tidak berafiliasi.**

## 8. Original firmware & backup
**WAJIB backup unitmu**; original dari operator/Huawei; komunitas tepercaya hanya sekunder; **jangan
campur**; **jangan commit** ke repo publik; verifikasi checksum kalau ada. `firmware/` di-`.gitignore`.
Lihat docs/02-backup-and-unlock.md, docs/06-recovery-brick.md.

## 9. Yang TIDAK bisa disertakan di repo
Hardware fisik; **HiTool/HiBurn proprietary**; **HiSilicon blob**; **firmware Huawei original**;
**operator unlock keys**; **lisensi upstream**; **garansi**. "Semua" = semua yang **terbuka & bisa
dikumpulkan** + skrip + checklist + recovery komunitas + referensi; **tidak** semua barang &
jaminan.
