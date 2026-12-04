# Community SDK & full Linux (no need Armbian)

Unitmu **HiSilicon Hi3798MV100 EC6108V9**. **Tidak ada image Armbian resmi.** Kamu bisa **full
Linux tanpa Armbian** memakai **komunitas SDK HiSTBLinux** + kernel vendor + rootfs **armhf**.

## SDK utama
- **`glinuz/hi3798mv100`** https://github.com/glinuz/hi3798mv100 — **`HiSTBLinuxV100R005C00SPC041B020`**;
  EC6108V9; Ubuntu 16.04 rootfs; `make build`; `hiboot`; `linux`; `prebuilts`; `emmc_partitions.xml`;
  `bootargs.txt`; `hi3798mv100_defconfig-0812`; `hi_kernel.bin`; `fastboot-burn.bin`; `bootargs.bin`;
  **no LICENSE found; proprietary; no guarantee.** **Vendor snapshot `vendor/hi3798mv100`.**
- **`lucamot/HiSTB`** https://github.com/lucamot/HiSTB — fork; `Dockerfile`; `yylloc` patch; same;
  **no LICENSE; no guarantee.** **`vendor/HiSTB`.**
- **`yuzhongbin/HiSTB`**, **`QGB/hi3796mv100`**, **Gitee mirrors**; **no license; verify.**
- **`HiSTBLinuxV100R005C00SPC050`** https://github.com/tegzwn/HiSTBLinuxV100R005C00SPC050 ;
  **`HiSTBLinuxV100R005C00SPC060`** `gitee lh736`; **SPC060** HiNas; **not exact SPC041B020; no license; verify; missing files; bitness.**
- **HiNas `histb.com`** community full Linux NAS on Hi3798MV100; **not SDK source but useful; no license guarantee.**
- **EC6108V9C mainline kernel** `loonpn/ec6108v9c-linux-kernel`; **same SoC not same board; GPL/LICENSES; no guarantee; not vendor SDK.**

## HiSTBLinux layout (verify exact version!)
`source/kernel/linux-3.18.y` (or `3.10.y`, `4.4.y`); `source/boot`; `source/rootfs`; `source/component`;
`source/msp`; `source/security`; `source/tee`; `prebuilts`; `configs/hi3798mv100`; `tools/linux`;
`tools/windows/HiTool`; `tools/linux/ADVCA`; `HiSTB-doc`; `out/hi3798mv100`; `cfg.mak`; `env.sh`;
`server_install.sh`; `hi3798mv100_defconfig`; `hi3798mdmo1d`; `mdmo1g`; `hi3798mdmo1g_hi3798mv100_cfg.mak`;
**proprietary blobs inside; not all source open; no re-license.**

## Build (see `docs/03-build-linux.md`, `docs/10-full-linux-no-armbian.md`, `scripts/02-build-histblinux.sh`)
```bash
# contoh komunitas; sesuaikan versi!
git clone https://github.com/glinuz/hi3798mv100
cd hi3798mv100/HiSTBLinuxV100R005C00SPC041B020
sh server_install.sh
cp configs/hi3798mv100/hi3798mdmo1d_hi3798mv100_cfg.mak ./cfg.mak   # EC6108V9 4G mdmo1d; atau mdmo1g; verifikasi!
source ./env.sh
make menuconfig
make build -j4 2>&1 | tee -a buildlog.txt
ls out/hi3798mv100/{fastboot-burn.bin,bootargs.bin,hi_kernel.bin}
```
`make hiboot`, `make linux`, `make prebuilts`, `make cfg.mak clean`, `mkbootargs`, `make_ext4fs`, `mkimage`. 
**Full Linux no need Armbian.** **armhf; vendor kernel; proprietary driver; no hardware accel guarantee; no guarantee.**

## Proprietary blob
See `sdk/PROPRIETARY-BLOBS.md`, `tools/PROPRIETARY.md`, `LICENSES.md`. **Not included separately; inside upstream SDK snapshot if present; not re-licensed; no key.**

## Secure boot
See `secure-boot/`, `sdk/PROPRIETARY-BLOBS.md`, `LICENSES.md`, `LINKS.md`. **Source/config locations; no key; no bypass; no irreversible commands.**

## Vendor snapshots in this kit
- `vendor/hi3798mv100` = `glinuz/hi3798mv100` snapshot (if collected; no `.git`; upstream license; huge; not re-licensed).
- `vendor/HiSTB` = `lucamot/HiSTB` snapshot.
- `vendor/huawei-ec6108v9` = `teasiu/huawei-ec6108v9`.
- **If huge not pushed to GitHub, use `git submodule add ...`; clone `--recursive`.** No guarantee.
