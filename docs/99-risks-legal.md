# 08 — Risiko, garansi, provider, kejujuran

## Kejujuran (wajib)
- **Saya/kit ini tidak bisa memverifikasi unit fisikmu.** Semua info dari **sumber publik &
  proyek komunitas**; **sumber kadang beda** (Hi3798MV100 vs Hi3796MV100; EC6108V9A Rockchip;
  RAM 1/2GB; 4/8GB; board revision; operator). **Verifikasi sendiri.**
- **Tidak ada image Armbian resmi.** Tidak ada jaminan **build berhasil**, **boot**, **hardware
  accel**, **WiFi**, **video**, **unlock**, **recovery**, atau **tidak brick**.
- **Apa yang tidak bisa disertakan:** hardware fisik; **HiTool/HiBurn proprietary**; **firmware
  Huawei original**; **lisensi upstream**; **kode/secure‑boot unlock**; **garansi**. "Kumpulin
  semua" = semua yang **terbuka & bisa dikumpulkan**, bukan semua barang & jaminan.
- **Tidak ada "beneran 100%".** Secara teknis komunitas membangun Linux di Hi3798MV100; **praktis
  tergantung unit & ketelitian kamu.**

## Risiko teknis
- **Bricking**: U‑Boot/partisi/bootargs salah; firmware salah model; tulis terputus; shorting
  salah; secure boot; storage rusak. Recovery **hanya** kalau bootrom + serial + tool + backup;
  **tidak dijamin**.
- **Data loss**: flashing menghapus partisi; backup original wajib; **jangan commit firmware/
  backup ke repo publik**; jangan pakai firmware tidak tepercaya (malware).
- **Kernel vendor tua** (~3.10/3.18), **ARMv7**, **driver/blob proprietary**; tidak semua
  aplikasi/Docker/kernel modern jalan; **tidak ada akselerasi hardware penuh di mainline**;
  media center penuh sulit. *(Inferensi.)*
- **Android 4.4 tua**; root/custom ROM bisa melemahkan keamanan; app modern tidak jalan.
- **Kompatibilitas**: jangan campur lintas **suffix/board/operator/storage/chipset**; firmware
  komunitas bisa salah; source bisa berubah; tool proprietary versi; **verifikasi checksum**.
- **Keamanan listrik**: TTL **3.3V**; jangan 5V/12V; GND; power stabil; listrik statis; pendingin.

## Garansi & operator
- **Modifikasi kemungkinan membatalkan garansi.** Flashing/root/unlock bisa melanggar **ketentuan
  operator** (mis. Ooredoo; China Telecom; dll.) & **ketentuan Huawei**. **Patuhi hukum setempat.**
- Unit **operator-locked** bisa tidak bisa di‑unlock; fitur IPTV/operator bisa hilang.
- **Tidak berafiliasi** dengan Huawei, HiSilicon, Armbian, operator, penulis upstream, tool
  vendor. **Ini bukan nasihat hukum/keamanan; tanpa garansi; risiko di pundakmu.**

## Provider lock & secure boot
- **Provider lock** ≠ root ≠ unlock bootrom ≠ secure boot off. Tidak dijamin bisa di‑unlock.
- Sumber komunitas menyebut **signature check/bypass** pada chip/board **tertentu** (contoh
  **EC6110T/HD96**), **tidak otomatis EC6108V9/HD60**. **Tidak dijamin.**

## Lisensi
Konten kit ini (docs/skrip/template) lisensi lihat `LICENSE`. **Vendor upstream** (`teasiu`,
`glinuz`, `lucamot`, SDK, firmware komunitas, tool) **tidak di-re-lisensi**; hormati upstream.
**Proprietary** (HiTool/HiBurn, Huawei firmware, HiSilicon blob) **tidak disertakan.** Lihat
`NOTICE.md`. **Jangan redistribusi firmware berhak cipta/operator/data pribadi.**
