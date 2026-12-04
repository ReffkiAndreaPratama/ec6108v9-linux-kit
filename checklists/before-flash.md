# Checklist — Before flashing (WAJIB)

## Persiapan hardware
- [ ] **Variant check** selesai (checklists/variant-check.md).
- [ ] **Unit cadangan / tidak mengganggu produksi.**
- [ ] **TTL‑USB 3.3V** + kabel + **GND↔GND, TX↔RX, RX↔TX**; **tidak 5V/12V**; driver adapter.
- [ ] **115200 8N1**; serial terminal; **log boot tanpa shorting dulu**; chipset terkonfirmasi.
- [ ] **Shorting tool**; **titik J16 / J15+J16 benar pada board kamu**; jangan shorting titik lain.
- [ ] **USB cable**; **Windows PC + driver** untuk **HiTool/HiBurn**; **PC Linux** untuk build;
  power stabil; **jangan cabut power saat menulis.**

## Persiapan software
- [ ] **Tool flashing** (HiTool v5.3.2 / HiBurn) dari **sumber tepercaya**; **checksum**; tidak
  "crack"; *(tidak bundled)*.
- [ ] **Partisi XML benar (4G vs 8G!)** + file recovery; **`SelectFile` disesuaikan**; `Sel` benar.
- [ ] **Bootargs** sesuai (console, baud, root device, rootfs, mtdparts); **U‑Boot** `fastboot-burn.bin`
  / `fastboot.bin`; `hi_kernel.bin`; rootfs; `baseparam`/`pqparam`/`fastplay`/`logo`/`deviceinfo`.
- [ ] (Linux) **SDK HiSTBLinux** + build host; kernel + U‑Boot + rootfs **armhf**; **driver/blob**
  jika perlu; tidak ada jaminan hardware.
- [ ] (Android) `adb`,`fastboot`,recovery,custom ROM **cocok**,unlock,backup; force update
  `update.img`; kode operator (tidak dijamin).

## Backup (WAJIB)
- [ ] **Original firmware dari unitmu** + partisi eMMC (`fastboot`,`bootargs`,`baseparam`,`pqparam`,
  `fastplay`,`logo`,`deviceinfo`,`recovery`,`kernel`,`system`,`userdata`,`misc`,`factory`,...).
- [ ] `bootargs.bin`,`baseparam.bin`,`pqparam`,`fastplay`,`logo.img`,`fastboot.bin`,`recovery.img`,
  `deviceinfo`, **XML partisi**, catatan bootargs/identitas.
- [ ] `adb backup`, sdcard backup, (root) `dd` **read‑only**; hasil diverifikasi.
- [ ] Backup disimpan **di luar perangkat**, **tidak di repo publik**, **tidak mengandung kunci/
  identitas operator/data pribadi yang tidak perlu**.
- [ ] **Recovery siap**: bootrom download + serial + tool + backup + recovery binaries
  (teasiu/vendor) + XML + kamu tahu cara restore.

## Pahami risiko
- [ ] **Brick risk**; **garansi hangus**; **provider lock**; **secure boot**; **tidak dijamin**;
  patuhi **ketentuan operator & hukum**; **tidak berafiliasi**; **tanpa garansi**.
- [ ] Tidak ada image Armbian resmi; **armhf; vendor kernel ~3.10/3.18; driver/blob; tidak semua
  hardware jalan; Android-only app tidak jalan.**
- [ ] Kamu **siap mengambil risiko**; punya waktu; unit cadangan; **jangan flash kalau ragu**.

**Kalau ada satu pun tidak bisa dipastikan, berhenti & verifikasi.**
