# NOTICE

## Honesty
This kit is **not** official. **Not affiliated** with Huawei, HiSilicon, Armbian, any operator
(Ooredoo, China Telecom, etc.), any upstream project, or any tool vendor. **No warranty. No
guarantee.** See docs/99-risks-legal.md. **Not legal advice.** Backup first; you take the risk;
follow operator & local law; don't modify devices you don't own / aren't allowed to.

## Model & chipset corrections
- User wrote "E6108V9"; official model **EC6108V9** (FCC QISEC6108V9).
- EC6108V9 = **HiSilicon Hi3798MV100** typical (some sources **Hi3796MV100**; Hi3798M); **EC6108V9A =
  Rockchip RK3128**; V93/V94/V97/V9C/V9U = Hi3798M; **verify**. **Don't mix firmware.**
- **No official Armbian image**; community builds **armhf + vendor kernel ~3.10/3.18 + HiSTBLinux +
  proprietary blobs**; **not guaranteed**.

## Upstream / community (not re-licensed)
- `teasiu/huawei-ec6108v9` — small **recovery/brick** kit (4G TTL); salinan verbatim di `recovery/`
  & `vendor/`. README upstream ringkas; **"相关工具见附录的资源"**; **no license found**;
  **not re-licensed**; tools appendix not included; risk. Upstream rights remain.
- `glinuz/hi3798mv100` — kernel + U-Boot + Ubuntu rootfs + **HiSTBLinuxV100R005C00SPC041B020 SDK**;
  `vendor/` if collected; **upstream license**; **not re-licensed**; **proprietary blobs**; **huge**;
  submodule/clone manual; no guarantee.
- `lucamot/HiSTB` — derivative; same note.
- Gitee `yaoguai_x/hi3798mv100`; XDA; forum.armbian.com; `ophub/amlogic-s9xxx-armbian`;
  CoreELEC/OpenWrt community; komunitas firmware (Night Firmware, Dangbei, universal, operator
  clearing); kode unlock komunitas (`6321`,`10010`,`131022`); **not official; not verified; not
  re-licensed; no guarantee; not affiliated.**

## Proprietary NOT included
**HiTool v5.3.2**, **HiBurnTool**, **HiBurn**, **HiBurnTool_v3.1**, **HiSilicon drivers/blobs**,
**Huawei original firmware**, **operator unlock keys**, **signature/secure-boot keys**, **appendix
tools** from upstream, **HiSTBLinux proprietary parts**. Obtain from trusted source; separate
terms; verify checksums; **not redistributed**.

## Community binaries copied verbatim (where present)
`recovery/teasiu-huawei-ec6108v9/*` & `vendor/huawei-ec6108v9/*` copied **as-is** from upstream
`teasiu/huawei-ec6108v9`. **No license found**; **not re-licensed**; upstream rights remain;
**4G; verify; adjust SelectFile; risk; not guaranteed; not affiliated.** Partition XML
`ec6108v9-4g-eMMC.xml` copied verbatim; **verify**. Our **template** & docs/scripts are MIT.

## Original firmware & user data
This kit includes **no** original Huawei/operator firmware. `firmware/` is empty & `.gitignore`d.
**Backup your own device; do not commit firmware/backups/secrets/keys/serials to public repos; do
not redistribute copyrighted/operator firmware.**

## Confidentiality
This notice doesn't affect any model/product confidentiality; it's about hardware/firmware rights.
