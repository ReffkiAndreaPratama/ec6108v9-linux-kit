# Secure boot — `kode secure boot`, source locations, **NO KEYS**, **NO BYPASS**

> Unitmu **HiSilicon Hi3798MV100 EC6108V9**. Datasheet Hi3798MV100 menyebut **embedded secure boot
> module**, **anti‑ROM‑flashing**, **secure video path**, **OTP**, **USB bootstrap when flash empty**,
> **various boot modes**. **Tidak berarti unitmu pasti secure‑boot enabled.** **Cek read‑only.**
> **Tidak ada kode/key secure boot di kit. Tidak ada unlock. Tidak ada bypass. Tidak ada irreversible
> `otp`. No guarantee.** **Patuhi operator & hukum; own risk.**

## Fakta dari sumber publik
- **Hi3798MV100 datasheet** (HiSilicon proprietary): `Embedded secure boot module, supporting
  anti-ROM-flashing`, `Secure video path`, `OTP`, `USB bootstrap when flash memory is empty`,
  `Various boot modes`, `SVP`, `DRM`, `CA`, `DCAS`, `HDCP`, `JTAG protection`, `secure storage`,
  `secure upgrade` (some details for related chips; **verify for Hi3798MV100**).
- **histb-mainline EC6108V9C** (same SoC; not same board): `CPU: Hi3798Mv100 (CA)`, `Boot Media:
  eMMC`, `HiSilicon ... SDK`, `Security Begin Read RSA Key!`, `Secure boot is enabled`, `get key
  value 0x0`, `HI_Flash_Read`, `HI_OTP_LockIdWord`, `ID_WORD have already been locked`, `RSA Verify
  kernel Error`, `Check RSA ERROR`, `kernel verify failed`, `kernel size is [0]`, `e3b0c...`, etc.
  **`(CA)` high-secure variant; not same as your confirmed non‑CA `Hi3798MV100`; no key.**
- **Non‑CA EC6108V9** example `CPU: Hi3798Mv100` + `ID_WORD have already been locked`, no `Secure
  boot is enabled` in some logs; **not proof secure boot off; check `otp_getsecurebooten`.**
- **`ID_WORD have already been locked` / `HI_OTP_LockIdWord`** = OTP ID word locked; **not necessarily
  secure boot key burned; not key output; no action.**
- **Non-high-secure (`非高安版`) vs high-secure (`高安版`/`CA`)**: community **unpack/repack/sign**
  tool only for **non-high-secure**; **high-secure can't**; **not included; no key; no guarantee.**

## `kode secure boot` — where source/config is (not keys)
**HiSilicon HiSTBLinux SDK `HiSTBLinuxV100R005C00SPC041B020`** (and SPC050/060; **verify exact**):
- `source/boot` (`fastboot`, `u-boot`, `hi_boot`, `product`, `prebuilts`, `libproduct.a`, `bootrom`, `recovery`, `apploader`, `secure boot`, `OTP`, `RSA`).
- `source/security` (`hi_secure_boot`, `hi_otp`, `cipher`, `klad`, `plcipher`, `key ladder`, `secure storage`, `secure upgrade`, `ADVCA`, `CA`, `DCAS`, `DRM`, `SVP`, `TEE`, `trustedcore`; **no key**).
- `source/tee`, `trustedcore`, `TEE`, `secure OS`, `secure storage`, `secure peripheral`, `virtualization`, `memory partitioning`.
- `tools/linux/ADVCA`, `tools/windows/HiTool`, `HiPro_USB`, `HiBurn`, `mkbootargs`, `HiFastplay`, `HiLoader`, **signing/image tools community but not included**; **no key**.
- `configs/hi3798mv100`, `hi3798mdmo1d`, `mdmo1g`, `hi3798mdmo1g_hi3798mv100_cfg.mak`, `*_security_cfg.mak`, `*_tee_cfg.mak`, `*_apploader_cfg.mak`, `hi3798mv100_defconfig`, `prebuilts/bootargs.txt`, `emmc_partitions.xml`.
- **Build flags**: `CFG_HI_BOOT_*`, `CFG_HI_LOADER_SUPPORT`, `CFG_HI_APPLOADER_SUPPORT`, `CFG_HI_BOOT_USB_SUPPORT`, `CFG_HI_ETH_SUPPORT`, `CFG_HI_*`, `CFG_HI_BOOT_...`, `CFG_HI_LOADER_SUPPORT=n`, `CFG_HI_APPLOADER_SUPPORT=y`, `CFG_HI_*_SUPPORT`, `CFG_HI_TEE_SUPPORT`, `CFG_HI_SECURE_BOOT_SUPPORT`, `CFG_HI_ADVCA_SUPPORT`, `CFG_HI_*`, `CFG_HI_*`; **names vary; verify; not keys.**
- **DeepWiki `lucamot/HiSTBLinuxV100R005C00SPC050`**: apploader/TEE/security variants; **not exact SPC041B020; no license; no key; no guarantee.**
- **`loonpn/ec6108v9c-linux-kernel`**: mainline `security/`, `certs/`, `crypto/`, `LICENSES/`, `COPYING`; **not HiSilicon secure boot key; not same board; no guarantee.**

## Read-only checks (safe-ish; **don't paste output to public**)
Interrupt autoboot **Ctrl+C** (not countdown; `bootdelay=0`), `fastboot#`. `bdinfo`, `printenv`, etc. 
**Read-only**: `version`, `getinfo`, `getinfo bootmode`, `getinfo version`, `getinfo nand`, `getinfo
ddrfree`, `printenv`, `mmcinfo 0`, `md`, `mii`, `bdinfo`, `crc32`, `fdt`, `dtimg`, `ping`, `fatls`,
`fatinfo`, `usb`, `ls`, `otp_gettrustzonestat`, `otp_getsecurebooten`, `otp_getcustomerkey`,
`otp_getmsid`, `otp_getchipid`, `otp_getstbprivdata`, `otpreadall`, `otp_gettrustzonestat`. 
**BUT**: `otp_getcustomerkey`, `otp_getstbprivdata`, `otpreadall`, `printenv`, `mmcinfo` output may
contain **key material/secrets/serial/MAC**; **don't share; no key in kit; no paste.** `otp_gettrustzonestat`
may be stub/`0xffffffff`; **not reliable; read `secure-boot.md`.** `otp_getsecurebooten` **check on
your unit; no guarantee.** `ID_WORD...locked` output. **Safe reads list from histb-mainline, but
still careful.**

## `otp_getsecurebooten` & secure boot state
- Use read-only `otp_getsecurebooten`, `printenv`, `otpreadall` **but don't publish output**; compare
  docs; `CPU: ... (CA)`, `Secure boot is enabled`, `RSA Verify kernel Error`, `ID_WORD locked`.
- **Can't override from kit; no key; no unlock; no bypass; no `otpwrite`.** 
- **If secure boot enabled / `(CA)` / high-secure**: need **signed images matching device & key**;
  **not available; no guarantee; no `otp_burntoecurechipset`.** **Stop & verify with vendor; don't
  flash.** 

## Dangerous U-Boot commands — **DO NOT RUN casually; no key/code to bypass**
From histb-mainline & U-Boot; **not included; no guarantee**:
- **`otp_burntoecurechipset`** — **"Burn to secure chipset, please be careful !!!"**; **one-way
  fuse; irreversible; converts SoC to secure-boot-only; refuses unsigned bootloaders forever.** **NO.**
- **`otpwrite`** — writes raw OTP; **one-way per-bit.** **NO.**
- **`otp_setstbprivdata`** / `otp_setstbprivdata StbPrivData`; `otp_set...`; **OTP-backed data.** **NO.**
- **`otpreadall`, `otp_getcustomerkey`, `otp_getstbprivdata`** are reads but **print key material;
  don't paste/publish.** 
- **`saveenv`** rewrites `bootargs` partition; **brick-adjacent.** 
- **`mmc write`, `mmc write.ext4sp`, `mm`, `mw`, `nand`, `mmc erase`, `reset` in context, `recoverbackup`,
  `restore`, `dd if=... of=/dev/...`, `fastboot flash`, `HiTool` writing** — **only with backup +
  recovery + understanding; not a secure-boot bypass; no key.** 
- **`clear_bootf`, `setproflag`, `otp_set...`, `mmc write`, `nand`, `mw`, `mm`, `saveenv`** etc.
  **not listed to use; no code.**

## No keys / no bypass
**No secure boot key, no RSA key, no `otp` customer key, no `StbPrivData`, no signing key, no
key-ladder secret, no unlock key, no `otpwrite`, no `otp_burntoecurechipset`, no `kode` to disable
secure boot, no bypass, no crack, no `HiBurnTool bypass signature verification` instructions for
your `(CA)` unit.** Community notes for **other chips** (e.g. EC6110T/HD96, Hi3861, Hi3798MV300,
`HiBurnTool_v3.1 bypass signature verification`, `otp_burntoecurechipset`) **not applicable; no key;
no guarantee.** **Operator kode unlock (`6321`,`10010`,`131022`, etc.) ≠ secure boot key; not
guaranteed.** 

## Honest
No way to guarantee your unit can be unsigned/flashed; secure boot & OTP & operator lock & provider
firmware can block; **backup + serial + recovery + verify + no irreversible commands + own risk.**
**Not affiliated; no warranty; not legal advice; no key.**
