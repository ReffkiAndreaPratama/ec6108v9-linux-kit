# 09 — Sumber & referensi

> Semua info dari **sumber publik & proyek komunitas**; sumber bisa berubah; **tidak dijamin**;
> **tidak berafiliasi**; **lisensi upstream tidak di-re-lisensi**; **tidak menyertakan proprietary
> & original firmware**. Verifikasi sendiri. *(Tanggal akses: 2026‑12‑04.)*

## Identitas perangkat
- **FCC ID QISEC6108V9**, produk code **EC6108V9**, "Huawei STB" — fccid.io/QISEC6108V9
  (internal photos, schematics metadata, block diagram, manual, test reports); ~2015.
- Manual EC6108V9 — manualslib.com (ports HDMI/AV/LAN/microSD; 4K; Dolby Digital Plus; recovery;
  etc.); **E6108V9 vs EC6108V9** klarifikasi; varian **EC6108V9A**.
- Spesifikasi komunitas EC6108V9 / EC6108V9A & varian (Wener "华为 EC6108V9 系列 (悦盒)";
  jenet-5g; Made‑in‑China; PDFCoffee/scribd; "Huawei STB EC6108V9 PDF"): **HiSilicon Hi3798M /
  Hi3798MV100 (kuad‑core Cortex‑A7 ARMv7, ~11000 DMIPS, GPU kuad‑core, 4K H.265)** vs **Rockchip
  RK3128**; Android 4.4.2; 1/2 GB RAM; 4/8 GB eMMC; V9A 1080p; 12V 1A; WiFi 802.11n; **sumber
  kadang menyebut Hi3796MV100**; varian V93/V94/V97/V9C/V9U.
- Board **HD60**; shorting **J16** / **J15+J16** (sumber komunitas); **EC6110 (Hi3798MV300, HD82)**
  & **EC6110T (Hi3798MV310, HD96)** adalah **chip lain**, jangan campur.

## Flashing Linux HiSilicon — proyek komunitas
- **glinuz/hi3798mv100** (GitHub): "How to build linux kernel with HiSilicon hi3798 arm, and
  create ubuntu rootfs"; EC6108v9 IPTV Hi3798mv100; **HiSTBLinuxV100R005C00SPC041B020**;
  `hi3798mv100_defconfig`; `make build`; output **`fastboot-burn.bin`, `bootargs.bin`,
  `hi_kernel.bin`**; **Ubuntu 16.04 rootfs**; **flash eMMC via HiTool**; **TTL pinout
  hi3798mv100-ec6109.jpg**; `emmc_partitions.xml`; `server_install.sh`; contoh log
  `CPU: Hi3798Mv100 ... DDR Size ... Chip Size`; sumber menyebut **2G 8G eMMC** pada contoh;
  **XDA menunjukkan penggunaan repo ini**. Salinan/submodule di `vendor/`.
- **lucamot/HiSTB** (GitHub; turunan serupa): kernel + U‑Boot + Ubuntu rootfs; **TTL + HiTool
  flash eMMC**; TTL diagram; `hi3798mv100-ec6109.jpg`. `vendor/`.
- **Gitee yaoguai_x/hi3798mv100**: kompilasi kernel, flash U‑Boot, Ubuntu 16.04 rootfs EC6108v9
  Hi3798mv100; **Ubuntu 16.04 32‑bit VM**; SDK `HiSTBLinuxV100R005C00SPC041B020`.
- **HiSTBLinux SDK** `HiSTBLinuxV100R005C00SPC041B020` (hi3798mv100/mv200); **kernel vendor**
  3.10/3.18; **ARMv7**; **blob proprietary**; **tidak di-re-lisensi di kit ini**.
- XDA **"Huawei EC6108v9 Custom ROM Installation"** (custom ROM; recovery; **Hisilicon** bukan
  Intel/Rockchip/Amlogic; saran repo `glinuz/hi3798mv100`; provider lock Ooredoo; dll.).
- Komunitas Cina: **HiTool v5.3.2 + TTL‑USB**; **board HD60**; **short J16**; firmware komunitas
  ("Night Firmware", Dangbei, universal, pembersih operator); **HiBurnTool bypass signature
  verification pada chip lain (EC6110T/HD96)**; **EC6108V9/HD60 risiko menengah**; **don't mix
  firmware across suffix**; **triple boot Android+CoreELEC+OpenWrt** (komunitas, **tidak
  diverifikasi**); **CoreELEC resmi Amlogic**; dll.

## Recovery / brick
- **teasiu/huawei-ec6108v9** (GitHub): "huawei ec6108v9 4G ttl线刷救砖" / "4G版本 TTL刷砖文档和工
  具"; **TTL转USB**; files `fastboot.bin`, `bootargs.bin`, `recovery.img`, `deviceinfo`,
  `baseparam.bin`, `pqparam`, `fastplay`, `logo.img`, **`ec6108v9-4g-eMMC.xml`**; README ringkas;
  "相关工具见附录的资源"; **lisensi tidak selalu jelas; tidak di-re-lisensi; risiko sendiri**.
  Salinan di `recovery/` & `vendor/`. `.gitignore` upstream.
- Firmware original & komunitas: operator/Huawei/forum tepercaya; **verifikasi; jangan campur;
  jangan commit**; original backup utama.

## Armbian
- **docs.armbian.org**; armbian.com; `ophub/amlogic-s9xxx-armbian` (**Amlogic/Allwinner/Rockchip;
  HiSilicon tidak dicantumkan**); **tidak ada image Armbian resmi EC6108V9**.
- **forum.armbian.com**: "Single Armbian image for RK + AML + AW (aarch64 ARMv8)" — sebut
  **Hi3798MV100 armv7, ancient kernel 3.10, able to build image from source on Build‑Armbian**;
  **"Armbian for HiSilicon Hi3798mv300"**; **"Armbian install on FormulerZ8 Hi3798C v200"**;
  panduan komunitas **boot Armbian USB Hi3798MV100**; **64‑bit pada chip lain** disebut, **tidak
  otomatis**. **Komunitas, bukan dukungan resmi; armhf; vendor kernel.**
- **CoreELEC** resmi Amlogic; versi HiSilicon komunitas; **tidak divertifikasi**. **OpenWrt**
  sebagian HiSilicon komunitas; **tidak divertifikasi**.

## Tool proprietary (tidak bundled)
- **HiTool v5.3.2**, **HiBurnTool**, **HiBurn**, **HiBurnTool_v3.1**, driver HiSilicon Windows,
  **TTL‑USB** adapters (CP2102/PL2303/FT232/CH340); **tidak disertakan**; verifikasi sumber;
  jangan "crack". Jalur Android: `adb`, `fastboot`, recovery.

## Android root / custom ROM komunitas
- Video Indonesia komunitas root EC6108 V9 + pasang APK (app banyak tidak jalan; terakhir update
  2020; dll.); video IPTV/unlock komunitas; kode unlock komunitas `6321`,`10010`,`131022`
  (**tidak dijamin**); **Night Firmware 20170924**; **Dangbei**; **universal**; pembersih
  operator; force update `upgrade/update.img`; recovery; `172.16.20.14`; `Win+B`. **Tidak
  resmi; risiko; tidak dijamin; tidak berafiliasi.**

## Hukum & kejujuran
- Patuhi **ketentuan Huawei/operator**, **hukum setempat**, **hak cipta/lisensi upstream**;
  **garansi**; **tidak ada jaminan**; **bukan nasihat hukum**. **Firmware/backup bisa mengandung
  kunci/identitas; jangan publish.** Kami **tidak** bisa memverifikasi unitmu.

*(Catatan: sebagian thread forum/video tidak bisa di-fetch penuh; informasi dari hasil pencarian
publik; verifikasi ke sumber asli.)*
