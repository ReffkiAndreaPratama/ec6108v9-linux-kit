# HiSTBLinux proprietary blobs — inside upstream SDK; NOT re-licensed

> **`HiSTBLinux` is not claimed to be fully open source.** **HiSilicon proprietary & confidential**
> + embedded components. **We don't extract/repackage proprietary blobs. We don't re-license. We
> don't include keys. No guarantee.** **Verify upstream license + hardware.**

## What is "HiSTBS proprietary blob"? (`histbs proprietary blob`)
Typical **binary/firmware/library** pieces in **`HiSTBLinuxV100R005C00SPC041B020`** (and SPC050/060,
Android SDKs) needed to boot/play/secure Hi3798MV100; **not all source open**. Names vary; **find
with `find`, read license; no guarantee**. Examples (not exhaustive; not keys):

- **Boot/fastboot/U-Boot**: `fastboot.bin`, `fastboot-burn.bin`, `fastboot-bin.bin`, `hi_boot`, `fastboot`, `recovery.img`, `bootargs.bin`, `hi_kernel.bin`, `uImage`, `zImage`, `u-boot`, `l-loader`, `AUXCODE.img`, `BOOT_*.reg`, `hi3798mdmo*_*.reg`, `baseparam.bin`, `pqparam`, `fastplay`, `logo.img`, `deviceinfo`, `panelparam`, `misc`, `factory`, `backup`, `system`, `userdata`, `kernel`, `iptv_data`, `cache`, `*.burn`.
- **Board/DDR/params**: `hi3798mdmo1d`, `mdmo1g`, `hi3798mdmo1g_hi3798mv100_ddr3_1gbyte_16bitx2_4layers_emmc.reg`, `hi3798mdmo1d_hi3798mv100_ddr3_1gbyte_16bitx2_4layers_emmc.reg`, `baseparam`, `pqparam`, `fastplay`, `logo`, `hi_drv_pdm`, `PDM`, `higo`, `hi_go`, `higo.adp_gfx`, `hi_go_bliter`.
- **Kernel MSP/driver**: `source/kernel/linux-3.18.y/drivers/msp`, `hi_drv_*`, `hi_msp`, `msp`, `vfmw`, `hwmedia`, `softlib`, `hwcodec`, `hwdec`, `imedia`, `h264idct`, `IMedia_Viddec_*`, `IMEDIA_FLAG_DISABLE_ARM`, `himciv200`, `hi_mci`, `mmc`, `nand`, `gpio`, `i2c`, `uart`, `usb`, `ethernet`, `wifi`, `sdio`, `hdmi`, `audio`, `venc`, `vdec`, `vfmw`, `hwm`.
- **Multimedia**: video decode H.265/H.264/AVS+/MVC/MPEG2/MPEG4/VC1/VP6/VP8, H.264 encode, Dolby/DTS, **secure video path (SVP)**, **hardware accel**, `hi_media`, `hi_unf`, `hi_mpi`, `hi_vdec`, `hi_venc`, `hi_disp`, `hi_hdmi`, `hi_ao`, `hi_ai`, `hi_vpss`, `hi_vo`, `hi_gfx`, `hi_tde`, `hi_jpeg`, `hi_png`, `hi_osd`, `hi_higo`, `hi_go`, `hi_drm`, `hi_otp`, `hi_cipher`, `hi_klad`, `hi_plcipher`, `hi_tee`, `trustedcore`, `TEE`, `secure storage`, `DRM`, `CA`, `ADVCA`, `DCAS`, `ChinaDRM`, `HDCP`.
- **Libraries/toolchain**: `libproduct.a`, `*.a`, `*.so`, `*.ko`, `prebuilts`, `arm-histbv310-linux`, `arm-hi stbv320-linux`, `arm-linux-gnueabihf`, `arm-linux-gnueabi`, `arm-histbv310-linux-`, `CROSS_COMPILE`, `LIBSPRODUCT`, `HiSTBLinux` toolchain; `source/boot/product/libproduct.a`.
- **Security**: `source/security`, `source/tee`, `tools/linux/ADVCA`, `hi_secure_boot`, `hi_otp`, `otp`, `cipher`, `klad`, `plcipher`, `key ladder`, `RSA`, `trustedcore`, `secure upgrade`, `secure boot`, `CFG_HI_BOOT_*`, `*_security_cfg.mak`, `*_tee_cfg.mak`, `*_apploader_cfg.mak`, **no keys**.
- **Firmware/model**: `fastplay`, `baseparam`, `pqparam`, `hi3798*_cfg.mak`, `deviceinfo`, `hi3798mdmo*`, `StbPrivData`, `Stb mac`, `device serial`, `MAC`, `operator customization`, `IPTV` `huawei_iptv_data_2.0`, `iptv_data`, `recoverbackup`, `update.zip`, `update.img`, `upgrade`, `logo`, `panelparam`, **no original/operator firmware in kit**.

## What this kit includes
- **References to upstream SDK**, **vendor snapshot `vendor/hi3798mv100` / `vendor/HiSTB` if collected**, **not separate proprietary blob package**. 
- **Community recovery `fastboot.bin`, `recovery.img`, `baseparam.bin`, `pqparam`, `fastplay`, `logo.img`, `deviceinfo`, `bootargs.bin`, XML from `teasiu` copied verbatim** — **community recovery, not original Huawei, not re-licensed, 4G, no guarantee.** 
- **No `hi_kernel.bin`, no `rootfs*.ext4`, no `fastboot-burn.bin`, no proprietary blob package built by us.** 

## What to do on your device
- **Backup original `fastboot`, `bootargs`, `baseparam`, `pqparam`, `fastplay`, `logo`, `deviceinfo`, `recovery`, `kernel`, `system`, `userdata`, `backup`, `misc`, `factory`, `iptv_data`, `cache`, etc.** before changing. 
- **Use proprietary blobs only from SDK/trusted source matching your hardware & secure-boot state; don't mix; verify license; no key; no guarantee.**
- **High-secure `(CA)` / secure boot** units may reject unsigned/mismatched images; **no bypass; no key; no guarantee; no irreversible `otp`.** 
- **Full Linux no need Armbian still needs vendor kernel + proprietary driver for full hardware; not guaranteed.**

See `LICENSES.md`, `tools/PROPRIETARY.md`, `secure-boot/README.md`, `LINKS.md`, upstream SDK docs.
