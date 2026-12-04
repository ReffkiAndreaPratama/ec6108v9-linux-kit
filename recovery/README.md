# Recovery / de‑brick

Lihat **docs/06-recovery-brick.md**. Ringkas:

- **Serial TTL 3.3V 115200**; **bootrom download**; **shorting J16 / J15+J16** (verifikasi board
  HD60!); **HiTool/HiBurn** (proprietary, **tidak bundled**); **backup original**; **XML partisi
  4G/8G**; **jangan cabut power saat menulis**; **jangan membabi‑buta flash**.
- **`recovery/teasiu-huawei-ec6108v9/`** — salinan verbatim dari **`teasiu/huawei-ec6108v9`**
  (4G TTL brick rescue): `fastboot.bin`, `bootargs.bin`, `recovery.img`, `deviceinfo`,
  `baseparam.bin`, `pqparam`, `fastplay`, `logo.img`, `ec6108v9-4g-eMMC.xml`, `README.md`. HiTool
  appendix upstream **tidak** disertakan. **4G; verifikasi; sesuaikan `SelectFile`; lisensi tidak
  selalu jelas; tidak di-re-lisensi; risiko sendiri; tidak dijamin.**
- **`vendor/huawei-ec6108v9/`** — salinan upstream (tanpa `.git`). Lihat upstream untuk appendix
  & issues.
- **Jalur Android**: recovery mode; force update `upgrade/update.img`; nandroid; original/custom
  komunitas; unlock. docs/07.
- **Original backup utama.** `firmware/` di-`.gitignore`; jangan commit firmware/secret.
