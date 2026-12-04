# LINKS — kumpulan link berguna (EC6108V9 Hi3798MV100)

> **Link bukan berarti aman/cocok/berlisensi.** **Verifikasi sumber, checksum, lisensi, varian
> (EC6108V9 1+4G mdmo1d vs EC6108V9C/V9U 8G mdmo1g vs high‑secure `(CA)` vs NAND), secure boot,
> operator lock.** **Jangan pakai firmware/tool tidak tepercaya.** **Jangan commit key/secret.**
> *(Tanggal akses 2026‑12‑04; sebagian link komunitas tidak bisa di-fetch penuh.)*

## Device & chipset
- **FCC ID QISEC6108V9**: https://fccid.io/QISEC6108V9 (internal photos, schematics metadata, block diagram, manual; **schematics metadata only**).
- Manual EC6108V9: https://www.manualslib.com/manual/1302633/Huawei-Ec6108v9.html
- Spesifikasi komunitas EC6108V9/V9A/V9C: wener.me, jenet-5g, Made‑in‑China, pdfcoffee/scribd; **sumber kadang beda**.
- **Hi3798M V100 Brief Data Sheet**: https://www.silicondevice.com/file.upload/images/Gid1563Pdf_Hi3798MV100.pdf (HiSilicon copyright; **proprietary/confidential**; quad‑core Cortex‑A7 1.5GHz; Mali450; DDR3 max 2GB; USB bootstrap when flash empty; **embedded secure boot; anti‑ROM‑flashing; secure video path; OTP**; various boot modes; **not legal to copy; just reference**).
- HiSilicon docs: https://docs.hisilicon.com ; https://www.hisilicon.com ; support@hisilicon.com (**not legal advice; don't leak key output**).

## Huawei EC6108V9 hardware facts from community
- **HiSilicon Hi3798MV100** (some **Hi3796MV100**; **Hi3798M**; `(CA)` high‑secure variant; **Rockchip RK3128 only EC6108V9A**); quad‑core ARMv7 Cortex‑A7 ~1.5GHz; 1GB/2GB RAM; 4GB/8GB eMMC; Android 4.4.2; 4K H.265; **fastboot variants `mdmo1d` (EC6108V9 4G), `mdmo1g` (EC6108V9C/V9U 8G), etc.; don't mix**.
- **EC6108V9 / EC6108V9C / EC6108V9U / V93/V94/V97... not same firmware**; **high‑secure `(CA)` can't use non‑high‑secure tools**; **NAND can't adapt** (HiNas); **operator/provider lock**.
- histb-mainline EC6108V9C docs: https://histb-mainline.github.io/appendix/boards/ec6108v9c.html (flash layout; **J16 USB_BOOT near power switch**; bootargs; `otp_*` commands; `CPU: Hi3798Mv100 (CA)`; `Secure boot is enabled`; `ID_WORD have already been locked`; `HI_OTP_LockIdWord`; **safe reads vs irreversible commands**).
- EC6108V9C kernel repo (same SoC, not same board): https://github.com/loonpn/ec6108v9c-linux-kernel (mainline kernel source; `hi3798mv100_defconfig`; `mkimage`; releases; **GPL/LICENSES; verify; not necessarily EC6108V9 firmware**).

## Community SDK & Linux (full Linux, no need Armbian)
- **glinuz/hi3798mv100**: https://github.com/glinuz/hi3798mv100 (kernel + U‑Boot + Ubuntu rootfs; **HiSTBLinuxV100R005C00SPC041B020**; `HiSTB-doc`; `bootargs.txt`; `emmc_partitions.xml`; `hi3798mv100_defconfig-0812`; `hi3798mv100-ec6109.jpg`; `hitool-burn.png`; outputs `fastboot-burn.bin`, `bootargs.bin`, `hi_kernel.bin`; `rootfs_128M.ext4`; **no LICENSE found**; proprietary; no guarantee). **Vendor snapshot in `vendor/hi3798mv100`.**
- **lucamot/HiSTB**: https://github.com/lucamot/HiSTB (fork; Dockerfile; `yylloc` patch note; same SDK; **no LICENSE found**; proprietary; no guarantee). **Vendor snapshot in `vendor/HiSTB`.**
- **yuzhongbin/HiSTB**: https://github.com/yuzhongbin/HiSTB ; **QGB/hi3796mv100**: https://github.com/QGB/hi3796mv100 ; **Gitee mirrors**; **no license found; verify**.
- **HiSTBLinuxV100R005C00SPC050**: https://github.com/tegzwn/HiSTBLinuxV100R005C00SPC050 ; **gitee `lh736/HiSTBLinuxV100R005C00SPC060`**; **HiSTBLinuxV100R005C00SPC060**; **DeepWiki `lucamot/HiSTBLinuxV100R005C00SPC050`** (apploader/TEE/security variants; **not exact SDK041B020; verify**); **missing files/version/bitness issues**; **not re-licensed**.
- **histb.com / HiNas** (teasiu community): https://www.histb.com/devices ; https://www.histb.com/docs/nas-skill/kernel ; https://www.histb.com/docs/tutorial-basics/usb-flash (device adaptation; `mdmo1d`/`mdmo1g`; **high-secure & NAND can't adapt**; USB flashing; `armbian-ddbr` backup/restore; `kernel-hi3798mv100...`; `hi_kernel-hi3798mv100.bin`; `dd if=... of=/dev/mmcblk0p6`; **community; not official; no license guarantee; don't run dd without backup/understanding**).
- **teasiu/huawei-ec6108v9**: https://github.com/teasiu/huawei-ec6108v9 (4G TTL brick rescue; `ec6108v9-4g-eMMC.xml`; `fastboot.bin`, `bootargs.bin`, `recovery.img`, `deviceinfo`, `baseparam.bin`, `pqparam`, `fastplay`, `logo.img`; **no license found; risk; verify**). **Vendor + recovery snapshot.**
- **teasiu NAS threads**: https://www.znds.com/tv-1207323-1-1.html ; https://www.right.com.cn/forum/thread-8218040-1-1.html ; https://www.right.com.cn/forum/thread-7269215-1-1.html (**community; may need login; don't paste keys; no license; verify**).
- **armbian-ddbr backup/restore** (community Armbian, not HiSilicon official): https://www.znds.com/tv-1250062-1-1.html (`armbian-ddbr`; `/ddbr`; `BACKUP-arm-64-emmc.img.gz`; restore; **can't rescue bootrom brick; no license guarantee**).

## HiTool / HiBurn / burning tools (proprietary; not bundled)
- **HiBurn 工具使用指南** (HiSilicon proprietary; **no copying**; link only): https://www.scribd.com/document/693094484/HiBurn-%E5%B7%A5%E5%85%B7%E4%BD%BF%E7%94%A8%E6%8C%87%E5%8D%97 + upstream `HiBurn 工具使用指南.pdf`.
- **BurnTool 工具使用指南** (HiSilicon proprietary; link only): https://docs.hisilicon.com/repos/fbb_burntool/zh-CN/master/tool/BurnTool%E5%B7%A5%E5%85%B7%20%E4%BD%BF%E7%94%A8%E6%8C%87%E5%8D%97.html ; other `docs.hisilicon.com` BurnTool variants; **not HiTool-STB necessarily; no license guarantee**.
- **HiTool location in SDK**: `$SDK_DIR/tools/windows/HiTool` / `HiTool-BVT-X.X.X.zip` / `HiTool-STB-5.3.12`; `HiTool.exe`; `HiBurn.exe`; `mkbootargs`; `HiLoader`; `HiBurn`; `HiReg`; `HiFastplay`; `HiDebugger`; **not bundled**.
- **HiTool versions found on community mirrors (UNOFFICIAL, UNVERIFIED, not recommended/bundled)**: `HiTool v5.3.1.2`, `HiTool v5.3.12`, `HiTool-STB-5.3.12`, `HiTool v5.3.2`, `HiTool-HM-5.4.9`, `HiTool-5.3.1.2-OV`, `HiTool-BVT-5.0.58`; sources e.g. xitongzhijia, pcsoft, szjytx, mediafire, archive.org, gitcode, CSDN, 16rd (**some paid/ads/password/malware warnings; verify checksum; don't trust; no direct stable link included**).
- **Huawei HiBurn vs open-source hiburn**: `OpenHisiIpCam/hiburn` https://github.com/OpenHisiIpCam/hiburn (**MIT**, Python, TFTP/serial automation, **RAM-only**, for HiSilicon IP cameras; **NOT Huawei proprietary HiBurn; not EC6108V9 proof; not bundled**).
- **HiBurn Hi3861** (different chip; not relevant to Hi3798MV100 except source insight): harmonyos docs; `HiBurn.exe`; **not included**.
- **Programming hardware**: `SP32SW`, `SP325/SP328/SP328P`, `*.burn`, `bootrom_sel`, `USB_BOOT`, `HiUSBurn`, **Zadig** (`zadig.akeo.ie`); `神雕U盘格式化小工具`; **USB 2.0 FAT16/FAT32**; `HiPro_USB`, `HiIVE`, `PQTool`, `ToolPlatform`, `DevEco Device Tool`; **not bundled; no guarantee**.
- **Serial**: CP2102/PL2303/FT232/CH340; **3.3V not 5V**; **minicom/screen/picocom/PuTTY**; `console=ttyAMA0,115200`; **not a key source**.

## Backup & recovery
- `docs/02-backup-and-unlock.md`, `docs/06-recovery-brick.md`, `checklists/before-flash.md`, `backup/`, `recovery/`, `partitions/`.
- `teasiu/huawei-ec6108v9` recovery; `glinuz/hi3798mv100` `emmc_partitions.xml`; `histb-mainline` flash layout; `histb.com` `armbian-ddbr`.
- **Original firmware**: from **your device** first; then operator/Huawei; trusted community; **don't mix; don't commit; verify checksum; not bundled**.
- Android backup `adb backup`, `adb pull`, `nandroid`, recovery `Apply update from backup`, `update.zip`, `backup` partition `/dev/block/platform/hi_mci.1/by-name/backup`, `recoverbackup`, `dd read-only`, **HiTool `HiBurn` export image/upload**; **`dd of=` only with backup/understanding; never blindly**.

## Secure boot (source & docs; NO KEYS)
- **Hi3798MV100 datasheet**: embedded secure boot; anti‑ROM‑flashing; secure video path; OTP; USB bootstrap when flash empty; various boot modes; **not proof your unit isn't secure-boot enabled**.
- `histb-mainline`: `CPU: Hi3798Mv100 (CA)`, `Secure boot is enabled`, `RSA Verify kernel Error`, `ID_WORD have already been locked`, `HI_OTP_LockIdWord`, `Security Begin Read RSA Key`, `HiFlash_Read`, `Stb mac`, etc.; **`(CA)` = high-secure variant; not same as non-high-security**.
- `docs/secure-boot...` not upstream; **kit `secure-boot/`**. 
- SDK `HiSTBLinuxV100R005C00SPC041B020`: `source/boot`, `source/security`, `source/tee`, `trustedcore`, `tools/linux/ADVCA`, `configs/*_security_cfg.mak`, `*_tee_cfg.mak`, `*_apploader_cfg.mak`, `CFG_HI_*`, **cipher/klad/plcipher**, **key ladder**, **hardware root-of-trust**, **secure upgrade**, `CFG_HI_BOOT_...`; **verify version; not all configs apply**.
- `lucamot/HiSTBLinuxV100R005C00SPC050` DeepWiki: apploader/TEE/security variants; **not exact SDK; no license guarantee**.
- **Non-high-security firmware unpack/repack/sign community tool** (CSDN): `海思 Hi3798 Mv100 非高安版固件解包打包签名工具.rar`; **only non-high-security; high-secure can't; not included; no license; no guarantee; no key**.
- **Read-only U-Boot**: `version`, `getinfo`, `printenv`, `mmcinfo 0`, `md`, `mii`, `bdinfo`, `otp_gettrustzonestat`, `otpreadall`, `crc32`, `fdt`, `dtimg`, `otp_getsecurebooten`, `otp_getcustomerkey`, `otp_getstbprivdata`, `otp_getmsid`, `otp_getchipid`, `otp_gettrustzonestat`, `ID_WORD...`; **BUT `otp_getcustomerkey`, `otp_getstbprivdata`, `otpreadall` print key material; don't paste/publish; no key in kit**.
- **Dangerous U-Boot**: `otp_burntoecurechipset` (**irreversible one-way fuse; refuses unsigned bootloaders forever**), `otpwrite`, `otp_setstbprivdata`, `saveenv`, `mmc write`, `mm`, `mw`, `nand`, `reset` (in context), etc.; **DO NOT RUN casually; no key/code to bypass; no guarantee**.
- **No secure boot keys, no signing keys, no unlock codes, no fuse-burning instructions, no bypass**. Operator kode unlock (`6321`,`10010`,`131022`, etc.) **community, not secure boot key, not guaranteed**.

## OS (all; no need Armbian; links not images)
- **Android original** (Huawei 4.4.2 / operator) & **custom Android** komunitas; recovery; force update; root; `adb`/`fastboot`; **no official image; no guarantee**.
- **Full Linux no need Armbian**: `glinuz/hi3798mv100`, `lucamot/HiSTB`, `yuzhongbin/HiSTB`, `QGB/hi3796mv100`, `HiSTBLinuxV100R005C00SPC050/060`, `loonpn/ec6108v9c-linux-kernel`, `histb.com` **HiNas**; **Ubuntu 16.04/20.04 armhf contoh komunitas; original SDK rootfs; build your own; not official; no guarantee**.
- **Armbian**: https://www.armbian.org ; https://docs.armbian.org ; `ophub/amlogic-s9xxx-armbian`; forum.armbian.com Hi3798MV100/Hi3798mv300; **no official EC6108V9 image; community armhf + vendor kernel + patches; no guarantee**; **full Linux no need Armbian**.
- **CoreELEC**: https://wiki.coreelec.org ; **official Amlogic; HiSilicon community ports not verified; triple-boot community not verified**; not included.
- **OpenWrt**: **community HiSilicon not verified; not included**; not official for this exact box unless verified.
- **Recovery**: `recovery/`, `teasiu`, original, **serial + bootrom**; not OS image; no guarantee.
- **Rockchip EC6108V9A** separate; **not this user's confirmed HiSilicon unit**.

## Upstream licenses (verify)
- `MIT` `OpenHisiIpCam/hiburn`, `loonpn` GPL + `LICENSES/`; `HiSTBLinux` SDK **HiSilicon proprietary/confidential** + embedded components; HiSilicon docs **proprietary; no copying**; `glinuz`/`lucamot`/`yuzhongbin`/`QGB`/`teasiu` **no license found**; `Gitee` **no license declared**; CSDN **CC BY-SA articles but attachments separate**; community firmware **no license/no warranty**; **don't relicense; don't redistribute unknown/proprietary**.
- **This kit original content MIT**; **vendor not re-licensed**; **proprietary not included**; **no original firmware/keys**. See `LICENSES.md`, `NOTICE.md`.

## Build links (full Linux no Armbian)
- `docs/03-build-linux.md`, `docs/10-full-linux-no-armbian.md`, `scripts/02-build-histblinux.sh`, `scripts/03-build-kernel.sh`, `scripts/04-make-rootfs.sh`, `scripts/05-make-image.sh`, `scripts/06-flash-precheck.sh`.
- `make build`, `make hiboot`, `make linux`, `make prebuilts`, `mkbootargs -s 1M -r bootargs.txt -o bootargs.bin`, `make_ext4fs`, `mkimage`, `qemu-debootstrap`, `debootstrap --arch=armhf`, `qemu-arm-static`, `server_install.sh`, `env.sh`, `cfg.mak`, `hi3798mdmo1d`/`mdmo1g`, `hi3798mv100_defconfig`, `hi3798mv100_defconfig-0812`, `emmc_partitions.xml`, `bootargs`, `blkdevparts`, `root=/dev/mmcblk0pN`, `mem`, `mmz`, `console=ttyAMA0,115200`, `rootfstype=ext4`, `rootwait`, `bootm`, `mmc read`, `bootargs_1G/2G/512M`, `mem=...`, `mmz=...`.
- **Kernel newer versions (4.4/6.8 etc.) not guaranteed for Hi3798MV100 proprietary drivers; mainline not same as vendor; no hardware accel guarantee.**

## Lisensi / ketentuan
Patuhi Huawei/HiSilicon/operator/Armbian/upstream/tool; **tidak berafiliasi; tanpa garansi; no key; no unlock; no bypass; no brick guarantee; backup first; own risk.**
