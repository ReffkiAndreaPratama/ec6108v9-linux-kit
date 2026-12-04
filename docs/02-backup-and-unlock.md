# 02 — Backup original & unlock (WAJIB sebelum flashing)

> **Tidak ada rollback penuh tanpa backup.** Backup **dari unitmu sendiri**. Jangan mengandalkan
> firmware komunitas sebagai satu‑satunya recovery.

## 1. Catat identitas unit
- Model/suffix (EC6108V9 / V9A / V9C…), nomor board PCB, chipset, RAM, storage (4G/8G), Android
  version, `ro.build.fingerprint`, operator, `ro.product.*`, `ro.board.platform`, partisi.
- Foto PCB, silkscreen, titik shorting (J16/J15), label model.
- Simpan catatan **di luar** `firmware/` kalau mengandung serial/kunci; jangan commit ke repo
  publik.

## 2. Backup level Android (paling mudah, tidak butuh membuka PCB)
Kalau unit masih menyala:
```bash
adb devices
adb backup -apk -shared -all -f full-backup.ab        # backup app+data (perlu konfirmasi di layar)
adb pull /sdcard ./sdcard-backup                      # data user
adb shell cat /proc/partitions
adb shell mount
```
- Kalau **root**: bisa `dd` partisi eMMC. Lihat `scripts/01-backup-android.sh`. **Baca‑saja**
  (jangan `dd of=` ke perangkat!). Verifikasi hasil (`file`, `sha256sum`, `fsck` read‑only).

## 3. Backup level partisi eMMC (paling aman untuk rollback penuh)
Cara paling andal: **serial UART + bootrom download + HiTool/HiBurn** dari PC, atau `dd` kalau
sudah ada shell root/Linux di perangkat. Partisi penting Hi3798 (nama bisa beda; verifikasi
`/proc/partitions` & XML):
```
fastboot   (U-Boot; fastboot.bin)        bootargs    baseparam   pqparam
recovery   logo   fastplay   deviceinfo   misc   factory   kernel   system   userdata
(backup/cache/iptv_data/... tergantung board; 4G vs 8G!)
```
- Simpan **raw image** tiap partisi + **`bootargs.bin`, `baseparam.bin`, `pqparam`, `fastplay`,
  `logo.img`, `deviceinfo`, `fastboot.bin`, `recovery.img`** + **XML partisi** + catatan bootargs.
- **Jangan menimpa `fastboot`/U-Boot tanpa backup & kepastian.** U-Boot rusak = perlu serial
  recovery; kalau bootrom download tetap jalan mungkin bisa restore, tapi **tidak dijamin**.

## 4. Original firmware
- Prioritas: backup unitmu. Sekunder: original dari **operator/Huawei**; tertiary: **komunitas
  tepercaya** (dengan risiko). **Jangan campur lintas model/operator/storage.** Lihat
  firmware/README.md. **Jangan commit firmware ke repo publik** (`.gitignore`).

## 5. Unlock
- **Provider lock**: unit operator sering perlu **unlock** (kode, pembersih operator, flash
  original unlocked). **Tidak dijamin bisa.**
- **Secure boot / signature**: sebagian board menolak image tidak ditandatangani. Proyek
  komunitas menyebut bypass pada **chip lain**, **tidak otomatis** EC6108V9/HD60. **Tidak dijamin
  unitmu bisa di‑unlock.**
- **Root Android ≠ unlock bootrom ≠ secure boot off.** Tiga hal berbeda.

## 6. Recovery siap
Sebelum flashing Linux: pastikan kamu bisa **masuk bootrom download** (shorting + serial + HiTool),
punya **partisi XML + file recovery + backup**, dan tahu **baud & pin**. Lihat
[docs/06-recovery-brick.md](06-recovery-brick.md) & [recovery/README.md](../recovery/README.md).

## 7. Lisensi & kejujuran
Backup original milikmu; jangan redistribusi firmware berhak cipta/operator; vendor upstream
tidak di-re-lisensi. Lihat NOTICE.md.
