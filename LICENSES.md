# LICENSES — upstream, proprietary, no re-licensing

> **This kit's original docs/scripts/templates are MIT (`LICENSE`). Everything else keeps its own
> license/terms. We do NOT re-license upstream/proprietary. We do NOT include keys/firmware/tools
> whose redistribution isn't verified. Verify upstream `LICENSE`/`COPYING`/`LICENSES/` + docs.**
> **Not legal advice. Not affiliated.**

## This kit
- `LICENSE`: MIT for original content. `NOTICE.md`, `LINKS.md`, `docs`, `checklists`, `hardware`,
  `scripts`, `tools`, `partitions/*.template`, `secure-boot` notes, `os`, `backup`, `sdk` notes:
  **MIT for kit-authored parts**. 
- **No warranty. No guarantee. No secure boot keys. No unlock. No firmware. No proprietary tool.**

## Vendor snapshots (not re-licensed)
- `vendor/huawei-ec6108v9` ← `teasiu/huawei-ec6108v9`. README minimal. **No LICENSE found.** Recovery
  binaries copied verbatim; `ec6108v9-4g-eMMC.xml`; appendix not included. **Risk; verify.**
- `vendor/hi3798mv100` ← `glinuz/hi3798mv100`. **No LICENSE found** (Gitee says no license;
  "upstream code licenses apply"). Contains **`HiSTBLinuxV100R005C00SPC041B020`**; **HiSilicon
  proprietary/confidential** + embedded open-source components; **not re-licensed**; no guarantee.
- `vendor/HiSTB` ← `lucamot/HiSTB`. **No LICENSE found.** Fork; same SDK; Dockerfile; **not
  re-licensed**; no guarantee.
- `recovery/teasiu-huawei-ec6108v9` copied verbatim; **no license found; not re-licensed; risk**.
- `partitions/ec6108v9-4g-eMMC.xml` copied verbatim from `teasiu`; **not re-licensed; verify**.

## HiSilicon / HiSTBLinux / HiTool / HiBurn (proprietary; NOT included as separate redistributable)
- **HiSilicon datasheets & HiBurn/BurnTool/HiTool docs**: **HiSilicon copyright; proprietary &
  confidential; "non-written permission no copy/distribute"; no warranty; product contract; not
  included; link only; don't copy.** 
- **HiSTBLinux SDK** `HiSTBLinuxV100R005C00SPC041B020`: SDK may contain proprietary HiSilicon
  binaries/blobs + open-source components; **not re-licensed; read SDK license/docs; don't strip
  notices; don't redistribute unknown; no key.** Kit doesn't claim SDK is fully open source.
- **HiTool / HiBurnTool / HiBurn / HiBurnTool_v3.1 / HiTool-STB / HiTool-BVT / HiTool-HM /
  HiPro_USB / ToolPlatform / SP32SW / Zadig**: **not bundled; proprietary/unknown; separate terms;
  verify source/checksum; no crack; no redistribution; no warranty.** Some community mirrors not
  official; **not recommended; no license; no checksum verified.**
- **Proprietary blobs** (`*.bin`, `*.img`, `*.reg`, `*.a`, `*.ko`, `firmware`, `prebuilts`, `lib`,
  `trustedcore`, `ADVCA`, key-ladder, secure-storage, `msp`, `hi_drv_*`, `hi_msp`, `baseparam`,
  `pqparam`, `fastplay`, `fastboot`, `recovery`, `logo`, `deviceinfo`, `panelparam`, `hi3798*_cfg.mak`,
  `*.regs`, etc. inside SDK/recovery): **not re-licensed; not extracted/repackaged by us; verify;
  no key.**
- **Huawei original firmware / operator firmware**: **not included; copyright operator/Huawei; no
  redistribution; no guarantee; backup own; don't mix.**

## Open source found inside SDK / kernel (verify exact version/license)
- Linux kernel, U-Boot, BusyBox, GCC toolchain, Debian/Ubuntu rootfs components, iptables, etc.;
  **GPL/LGPL/MIT/BSD/others per component**; **vendor patches + proprietary parts**; **not
  re-licensed**; read `COPYING`, `LICENSE`, `LICENSES/`, `02.only for reference/免责声明.txt`,
  `HiSTB-doc`, `免责声明`, package copyrights. **EC6108V9C `loonpn/ec6108v9c-linux-kernel`** has
  `COPYING` + `LICENSES/`; **not automatically same board/firmware.**
- **OpenHisiIpCam/hiburn**: MIT (open-source alternative named hiburn; **not Huawei HiBurn**; not
  bundled; no guarantee for EC6108V9).
- **Community `histb.com` HiNas** (`kernel-hi3798mv100...`, `hi_kernel...`, `armbian-ddbr`,
  `hi3798mdmo1d/mdmo1g`, USB-flash `*.zip`, `fastboot` restores): **community; no license
  guarantee; not re-licensed; not included; no key.** 
- **CSDN/Gitee community notes** (`CC BY-SA` article text sometimes): **article license ≠ attachment
  license; attachments separate; no license; no key; no warranty; no redistribution rights assumed.**
- **Non-high-secure unpack/repack/sign tool**: **not included; no key; non-high-secure only;
  no license; no guarantee; high-secure `(CA)` can't.**
- **Armbian**: Armbian own licenses; `ophub` etc.; **no official EC6108V9 image; not re-licensed.**
- **CoreELEC/OpenWrt/HiNas/etc.**: own licenses; community ports; **not verified/included; no
  re-license.**

## Secure boot / keys / unlock (NOT included)
- **No secure boot keys**, no RSA keys, no `otp` customer key, no `StbPrivData`, no `otpreadall`
  output, no `otp_getcustomerkey`, no signing keys, no key ladders secrets, no `otpwrite`, no
  `otp_burntoecurechipset`, no fuse burning, no unlock keys, no provider unlock keys (`6321`,
  `10010`, `131022`, etc. not secure boot keys & not guaranteed), no bypass, no secure-boot
  disabling. **Secure boot source code ≠ key; link/source location ≠ redistribution right.**
- **Do not paste key output to public. Do not commit keys. Do not run irreversible `otp*`, `saveenv`,
  `mmc write`, `nand`, `mw`, `mm`, `dd of=...`.** 
- **Operator unlock** separate; patuhi ketentuan; no guarantee.

## "Kode secure boot" — where to look (not keys)
- `secure-boot/`, `LINKS.md`, `vendor/hi3798mv100/HiSTBLinuxV100R005C00SPC041B020/{source/boot,
  source/security,source/tee,tools/linux/ADVCA,configs}`, `*_security_cfg.mak`, `*_tee_cfg.mak`,
  `*_apploader_cfg.mak`, `trustedcore`, `cipher`, `klad`, `plcipher`, `hi_otp`, `otp_*`,
  `CFG_HI_BOOT_*`, `CFG_HI_*`, histb-mainline docs, HiSilicon proprietary docs. **Verify license
  & version; no key.**

## Practical
- Before redistributing your own repo: `git check-ignore`, search for `.key`, `.pem`, `otp`, `fuse`,
  `firmware`, `backup`, `secret`, `token`, `password`, `StbPrivData`, `customerkey`, `serial`;
  **don't publish backups/firmware/keys; use private repo or submodules; keep own license; don't
  strip notices.** 
