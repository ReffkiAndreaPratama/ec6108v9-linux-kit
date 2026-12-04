# 06 — Recovery / de‑brick

> Kalau perangkat tidak boot, **jangan flash lagi secara membabi‑buta.** Pertama diagnosa serial.

## Langkah recovery (urutan)
1. **Jangan cabut power saat menulis.** Tunggu tool selesai.
2. **Serial TTL**: sambung, lihat log; apakah `Bootrom start`, `Boot from eMMC`, `Fastboot`, error
   U-Boot, kernel panic, rootfs tidak ketemu, dsb. **Titik kegagalan menentukan tindakan.**
3. **Bootrom download mode**: lepas listrik; **shorting J16 / J15+J16** (verifikasi!); power on +
   USB ke PC; masuk **HiTool/HiBurn**; lepas shorting.
4. **Restore** dari **backup original** atau **recovery komunitas tepercaya** (cocok model/board/
   storage!); restore **`fastboot`/U-Boot** hanya kalau kamu punya backup & paham; **XML partisi**
   benar; **bootargs** benar.
5. **Kalau U-Boot rusak tapi bootrom download jalan**: flash U-Boot + partisi dari PC; kalau
   bootrom **tidak** jalan → kemungkinan brick hardware; serial + tool + backup mungkin tidak
   cukup. **Tidak dijamin.**

## Recovery komunitas: `teasiu/huawei-ec6108v9`
- GitHub **`teasiu/huawei-ec6108v9`**: *"huawei ec6108v9 4G ttl线刷救砖"* / **"4G版本 TTL刷砖文档和
  工具"** (4G version TTL serial flashing brick rescue); **TTL转USB**; "相关工具见附录的资源".
- Files (salinan verbatim di `recovery/teasiu-huawei-ec6108v9/`, juga `vendor/`):
  `fastboot.bin`, `bootargs.bin`, `recovery.img`, `deviceinfo`, `baseparam.bin`, `pqparam`,
  `fastplay`, `logo.img`, **`ec6108v9-4g-eMMC.xml`**, `baseparam.bin`, `.gitignore`, `README.md`.
- **4G** version; partisi XML `Start/Length` untuk eMMC 4G; **8G/board lain bisa beda!**;
  `SelectFile` path Windows harus disesuaikan; **lisensi tidak selalu jelas; tidak di-re-lisensi;
  risiko sendiri; tidak dijamin.**
- Kami **tidak** menyertakan **HiTool**; ambil tool dari upstream appendix/sumber HiSilicon
  tepercaya; verifikasi checksum.

## Jalur Android recovery (tidak ganti OS)
- **Recovery mode**: kiri/kanan saat boot / mati‑hidup cepat; **force update** USB
  `upgrade/update.img` (tekan **Home**); **nandroid** backup via recovery komunitas; `adb`;
  `fastboot`; flash original/custom komunitas; unlock operator. Lihat docs/07-android-root-alt.md.

## Kalau tidak bisa masuk apa‑apa
- Pastikan **GND**, **TX/RX tidak tertukar**, **3.3V**, **baud 115200**, kabel, driver, PC port.
- Pastikan **shorting titik benar** & dilepas pada waktu tepat; coba power ulang; pakai USB port
  lain; tanpa hub.
- **Tanpa serial + bootrom + backup + tool + partisi, tidak ada jaminan recovery.** Unit **brick**
  mungkin perlu **serial + HiTool + recovery binaries + original backup**; jika tetap tidak,
  **hardware rusak / secure boot**; **tidak dijamin.**

## Disclaimer
**Bukan nasihat; tanpa garansi; risiko di pundakmu; patuhi hukum & ketentuan operator; tidak
berafiliasi dengan Huawei/HiSilicon/penulis upstream.**
