# 07 — Jalur Android root + custom ROM (tidak ganti OS Linux)

Kalau tujuanmu **bukan** Linux penuh, ini jalur **lebih aman**. Tetap Android 4.4.2 (tua!), tapi
bisa root, custom ROM, pembersih operator, app store, dll. **Banyak app modern tidak jalan.**

## Kemampuan built‑in
- **Recovery mode**: saat boot tekan kiri/kanan remote; atau mati‑hidup cepat.
- **Force update (强制升级)**: tahan **Home** saat boot; USB dengan **`upgrade/update.img`**.
- **Default IP** komunitas `172.16.20.14`; **Browser shortcut** `Win+B` (keyboard).
- **Kode pengaturan/unlock komunitas**: `6321`, `10010`, `131022` (**tidak dijamin**; sumber
  komunitas; coba hati‑hati; tidak mengubah hak operator secara otomatis).

## Root
- Banyak tutorial komunitas (termasuk video Indonesia untuk **EC6108 V9**; forum Cina). Umumnya:
  root tool komunitas; `adb`; `su`; busybox; lalu pasang APK. **App banyak yang tidak bisa dibuka**
  karena Android 4.4 & app store terbatas; beberapa video Cina menunjukkan ini.
- **Root ≠ unlock bootrom ≠ secure boot off.** Provider lock bisa tetap; custom ROM butuh unlock.

## Custom Android firmware komunitas (tidak resmi)
- **"Night Firmware" (夜晚固件) 20170924**; versi **Dangbei/当贝** bersih; paket **universal
  flashing**; **pembersih operator**; versi tunggal lintas wilayah; dll. **Hanya untuk model &
  board & storage & operator yang cocok!**
- **Jangan campur firmware lintas suffix/board/operator/storage.** Sumber komunitas & risiko;
  tidak resmi; **tidak dijamin aman/bebas malware**; sumber menyebut **lepas malware** komunitas.
  Pakai sumber tepercaya; backup dulu; verifikasi checksum kalau ada; **hanya flash yang kamu
  pahami.**

## Backup dulu
Lihat docs/02-backup-and-unlock.md. **Nandroid/recovery backup** + `adb backup` + (root) `dd`
read‑only + original firmware. **Jangan flash tanpa backup.**

## Risiko
Android 4.4 sangat tua (keamanan, TLS, app); root bisa melemahkan keamanan; custom ROM komunitas
bisa tidak stabil / berisi malware; operator lock; brick. **Tidak dijamin.** Untuk Linux penuh lihat
docs/03-build-linux.md / docs/04-armbian.md. Untuk recovery docs/06-recovery-brick.md.
