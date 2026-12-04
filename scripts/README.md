# Scripts

Skrip **bantu**. **Tidak ada skrip yang auto‑flashing / menulis ke perangkat.** Semua **read‑only**
atau **build-only** + **dry‑run checklist**. **Kamu** menjalankan tool proprietary (HiTool/HiBurn)
secara manual setelah **backup + recovery + konfirmasi**. `set -euo pipefail`. **Tanpa jaminan.**

## Daftar
- `00-check-env.sh` — cek tool build host (git/gcc/make/qemu/debootstrap/...); read‑only.
- `verify-device.sh` — kalau ada `adb`, kumpulkan `/proc/cpuinfo`, `/proc/version`, props, partisi
  (**read‑only**); kalau tidak, print instruksi serial/PCB; **tidak menulis**.
- `01-backup-android.sh` — `adb backup`, pull sdcard, kumpulkan info, **opsional** `dd` read‑only
  kalau root; output `backup-out/`; **tidak menulis ke perangkat**; verifikasi; `.gitignore`.
- `02-build-histblinux.sh` — clone SDK komunitas kalau belum ada; print konfigurasi `hi3798mv100`;
  `make build` hanya kalau `CONFIRM_BUILD=1`; **tidak flash**; **tidak auto**; verifikasi `defconfig`.
- `03-build-kernel.sh` — kernel saja; backup `defconfig`; `hi3798mv100_defconfig`; `menuconfig`
  opsional; `make`; **tidak flash**; verifikasi.
- `04-make-rootfs.sh` — `debootstrap` armhf + `qemu-arm-static`; second stage; `chroot` setup;
  **tidak flash**; **tidak dijamin**; butuh root & network; output `rootfs/`.
- `05-make-image.sh` — **placeholder jujur**: membuat image rootfs kosong via `truncate`+`mkfs.ext4`
  **hanya** kalau `CONFIRM_IMAGE=1`; **tidak flash**; **verifikasi partisi!**; output `rootfs.img`.
- `06-flash-precheck.sh` — **dry-run**: cek checklist, tool ada, XML valid, file recovery ada,
  backup ada, konfirmasi; **tidak menulis/flash**; **tidak memanggil HiTool**; output ringkasan.

## Keselamatan
- **Jangan jalankan `dd of=...`, `fastboot flash`, `HiTool`, `HiBurn`, `recovery` flashing** via
  skrip ini. **Backup dulu.** **Serial siap.** **Recovery siap.** **Variant check.** **Jangan
  shorting sembarang.** **3.3V.** **Tidak dijamin.**
- `firmware/`, `backup-out/`, `rootfs/`, `*.img`, `*.bin` (hasil) di-`.gitignore`; jangan commit
  backup/firmware/secret ke repo publik.
