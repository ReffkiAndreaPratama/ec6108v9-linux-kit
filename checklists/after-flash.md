# Checklist — After flashing

## Boot
- [ ] Perangkat **boot**; **serial log** tidak panic; tidak stuck di U‑Boot; tidak reboot loop.
- [ ] **console serial** `ttyAMA0` 115200; **rootfs** ketemu; **kernel** cocok; **modules** loaded.
- [ ] **login**; user; `dmesg`; `/proc/cpuinfo`; `uname -a`; `lsblk`; `df -h`; `mount`.

## Jaringan & akses
- [ ] **Ethernet/WiFi** (WiFi butuh driver/firmware HiSilicon; tidak dijamin); DHCP/static; **SSH**;
  `ping`; `ip a`; `dmesg`; jangan expose SSH ke internet tanpa hardening.

## Hardware
- [ ] **video/HDMI**; **audio**; **eMMC/USB/microSD**; **recovery** partisi utuh; **U‑Boot** utuh;
  **bootargs** benar; **baseparam/pqparam/fastplay/logo** (kalau relevan).
- [ ] **Video accel/4K/H.265/GPU** hanya jika driver/blob HiSilicon terpasang; **tidak dijamin**;
  sebagai headless server tidak kritis.

## Stabilitas & keamanan
- [ ] **Reboot**; **recovery** masih bisa; backup setelah sukses; `fsck`; jangan `dd of=` ke
  perangkat; set `apt` sumber cocok armhf + kernel vendor; jangan `apt full-upgrade` kernel tanpa
  paham; patuhi ketentuan; **tidak dijamin**.
- [ ] **Provider lock/secure boot** tidak berubah otomatis; tidak ada jaminan.

## Kalau gagal
- [ ] Lihat **serial log**; klasifikasi: U‑Boot? bootargs? kernel? rootfs? driver? partisi?; hentikan;
  pulihkan dari backup; docs/06-recovery-brick.md; **tidak membabi‑buta flash lagi**.
