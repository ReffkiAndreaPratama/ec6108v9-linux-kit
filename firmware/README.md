# Firmware & backups

**Folder ini sengaja kosong.** Kami **tidak** menyertakan firmware Huawei original, firmware
operator, atau backup. Lihat **docs/02-backup-and-unlock.md**.

## Wajib
- **Backup original dari unitmu** (partisi eMMC + `fastboot`,`bootargs`,`baseparam`,`pqparam`,
  `fastplay`,`logo`,`deviceinfo`,`recovery`,`kernel`,`system`,`userdata`,... + XML + bootargs +
  identitas), simpan **di luar perangkat & repo publik**.
- **Original firmware** utama dari unit/operator/Huawei; komunitas hanya sekunder & **tidak
  dijamin aman/cocok**; **jangan campur** model/suffix/board/operator/storage/chipset.
- **Verifikasi checksum** kalau ada; **jangan pakai firmware tidak tepercaya**; **jangan commit**
  firmware/secret ke repo publik.

## Recovery komunitas
Lihat `recovery/` & `vendor/`. **Tidak dijamin.** `.gitignore` mengabaikan `firmware/*`,
`backup-out/`, `*.img`, `*.bin`, `*.ab`, `rootfs/`, dll.; pengecualian README/`.gitkeep`.
