# 10 — Full Linux, **no need Armbian** (Hi3798MV100 EC6108V9)

User says Armbian not required. **Full Linux possible without Armbian.** Unitmu **HiSilicon
Hi3798MV100**, not Rockchip. 

## No official Armbian needed
Armbian official not required; no official EC6108V9 image. Build **Linux penuh** with **HiSTBLinux**
vendor kernel + **Ubuntu/Debian armhf** rootfs + **HiSilicon proprietary driver/blobs**. You can use
**HiNas** community, **glinuz**, **lucamot**, **yuzhongbin**, **QGB**, **SPC060**, **mainline
kernel** (separate; no hardware accel guarantee). **No Armbian.** 

## Build (full Linux)
See `sdk/README.md`, `docs/03-build-linux.md`, `scripts/02-build-histblinux.sh`,
`scripts/03-build-kernel.sh`, `scripts/04-make-rootfs.sh`, `scripts/05-make-image.sh`.

1. **Backup + serial + recovery + variant + secure-boot + no irreversible `otp`.**
2. **SDK** `HiSTBLinuxV100R005C00SPC041B020` (or SPC050/060; verify); **proprietary blobs**;
   **armhf**; **kernel vendor 3.10/3.18/4.4**; **driver**; no mainline guarantee.
3. **`make build`**; `make hiboot`; `make linux`; `make prebuilts`; `mkbootargs`; `make_ext4fs`;
   `mkimage`; `debootstrap armhf`; `qemu-arm-static`; build rootfs; install kernel/modules/driver;
   `fstab`; `bootargs`; **root=/dev/mmcblk0pN**; `blkdevparts`; `mem`; `mmz`; `console=ttyAMA0,115200`.
4. **Flash** `fastboot-burn.bin`, `bootargs.bin`, `hi_kernel.bin`, rootfs, etc. via **HiTool** (not
   bundled); **XML 4G/8G**; **mdmo1d/mdmo1g**; **no mix**; **no key**; **no guarantee**; **backup**.
5. **Test**: serial boot; login; SSH; `dmesg`; `lsblk`; network; recovery; **hardware accel only if
   proprietary driver + blob + setup; not guaranteed**. 

## OS targets (no need Armbian; not images in kit)
- **Ubuntu armhf** (community example 16.04; **not security-supported modern**; build current rilis
  if kernel allows; no guarantee); **Debian armhf**; original SDK rootfs; **BusyBox recovery**;
  **HiNas**; **Armbian optional**; **CoreELEC/OpenWrt separate community**; **not bundled**.
- **Android separate**; not Linux; **no mixing**. 

## What full Linux does NOT promise
- Not official; no image; no secure-boot key; no unlock; no proprietary blob included; no hardware
  accel; no WiFi/video guarantee; no provider lock removal; no brick protection; **own risk**. 

## Repo structure for full Linux
`sdk/`, `vendor/`, `secure-boot/`, `tools/`, `backup/`, `recovery/`, `partitions/`, `os/`, `scripts/`,
`docs/`, `LINKS.md`, `LICENSES.md`. 
