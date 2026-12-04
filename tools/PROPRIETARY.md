# Proprietary / NOT bundled

## Not included anywhere in this kit
- **HiTool**, **HiBurn**, **HiBurnTool**, **HiBurnTool_v3.1**, **HiTool-STB**, **HiTool-BVT**, **HiTool-HM**, **HiPro_USB**, **HiIVE**, **PQTool**, **ToolPlatform**, **BurnTool**, **HiReg**, **HiFastplay**, **HiLoader**, **HiDebugger**, `mkbootargs` binary, `HiUSBurn` driver, **SP32SW**, **Zadig**, **Windows drivers**.
- **HiSilicon proprietary blobs**: `*.a`, `*.so`, `*.ko`, `*.bin`, `*.img`, `*.reg`, `*.regs`, `firmware`, `prebuilts`, `lib`, `trustedcore`, `ADVCA`, `cipher`, `klad`, `plcipher`, `hi_drv_*`, `hi_msp`, `msp`, `baseparam`, `pqparam`, `fastplay`, `panelparam`, `hi3798*_cfg.mak`, `hi3798mdmo*_*.reg`, etc. **We do not extract/repackage proprietary blobs.** **We do not claim open source.** **We do not re-license.**
- **Secure boot**: **no keys**, no RSA keys, no `otp` customer key, no `StbPrivData`, no `otpreadall` output, no `otp_getcustomerkey`, no signing keys, no key-ladder secrets, no fuse-burning, no `otpwrite`, no `otp_burntoecurechipset`, no unlock, no bypass, no secure-boot disabling. **No `kode`/key.** **No provider unlock keys.**
- **Original firmware**: no Huawei/operator firmware; no `update.zip`; no `update.img`; no `backup` `update.zip`; no `hi_kernel` binaries from us; no `rootfs` images; no Android/Armbian/CoreELEC/OpenWrt images; no NAS images; **community recovery `fastboot.bin` etc. only in `recovery/teasiu...` copied verbatim upstream, not original Huawei firmware, not re-licensed, no guarantee**.
- **Backups**: no user data, no serial, no MAC, no deviceinfo with IDs, no `Stb mac`, no `otp` output; **your backups not in kit; `.gitignore`.**
- **Huawei/operator accounts**: no credentials, no tokens, no provider unlock, no gateway keys.

## Why
- **Proprietary & confidential** HiSilicon terms; no redistribution; **no license found** in community repos; **no checksum**; **no official stable link**; **malware risk**; **brick risk**; **secure boot**; **own risk**. **Not affiliated. No warranty.**
- **"all of it" = all openly collectible + docs + tools list + SDK references + recovery komunitas + secure-boot source locations + backup steps + OS links; NOT proprietary binaries/keys/firmware/guarantees.**

## Kalau kamu punya tool/SDK/blob sendiri
Simpan **di luar repo** atau **private repo**; hormati lisensi; jangan commit key; verifikasi checksum; jangan share ke publik. **Kit ini tidak membantu bypass; itu bukan tujuan.**
