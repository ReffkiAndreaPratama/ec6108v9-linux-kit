#!/usr/bin/env bash
# 01-backup-android.sh — READ-ONLY backup. Tidak menulis/flash ke perangkat.
# Output ke OUT_DIR. Verifikasi hasil. Jangan commit backup ke repo publik. Tanpa jaminan.
set -euo pipefail

OUT_DIR="${1:-backup-out}"
mkdir -p "$OUT_DIR"
STAMP="$(date +%Y%m%d-%H%M%S 2>/dev/null || echo backup)"
DEST="$OUT_DIR/android-$STAMP"
mkdir -p "$DEST"

echo "Output: $DEST"

if ! command -v adb >/dev/null 2>&1; then echo "adb tidak ditemukan."; exit 1; fi
adb devices
adb wait-for-device

# Info read-only
adb shell cat /proc/cpuinfo > "$DEST/cpuinfo.txt" 2>/dev/null || true
adb shell cat /proc/version > "$DEST/version.txt" 2>/dev/null || true
adb shell cat /proc/partitions > "$DEST/partitions.txt" 2>/dev/null || true
adb shell mount > "$DEST/mount.txt" 2>/dev/null || true
for p in ro.board.platform ro.hardware ro.product.model ro.product.device ro.build.fingerprint ro.build.version.release; do
  printf '%s=' "$p"; adb shell getprop "$p" 2>/dev/null | tr -d '\r' || true
done | tee "$DEST/props.txt"

# adb backup (butuh konfirmasi di layar perangkat)
echo "== adb backup (konfirmasi di layar!) =="
adb backup -apk -shared -all -f "$DEST/full-backup.ab" || echo "adb backup gagal/ditolak"

# pull sdcard
mkdir -p "$DEST/sdcard"
adb pull /sdcard "$DEST/sdcard" 2>/dev/null || echo "pull sdcard kosong/gagal"

# Opsional root dd READ-ONLY (tidak menulis!). Hanya kalau `su` ada. Skip default.
if adb shell 'command -v su' 2>/dev/null | tr -d '\r' | grep -q .; then
  echo "root terdeteksi. Opsional dd read-only..."
  echo "Keamanan: script ini TIDAK menjalankan dd of= ke perangkat. Untuk partisi raw, jalankan manual dengan paham."
  # Contoh read-only (JANGAN uncomment tanpa paham + space cukup + partisi benar):
  # adb shell su -c 'dd if=/dev/block/mmcblk0 of=/sdcard/mmcblk0.img bs=1M' ...
  # adb pull /sdcard/mmcblk0.img "$DEST/"
fi

echo "== Verifikasi =="
find "$DEST" -maxdepth 2 -type f -printf '%p %s bytes\n' 2>/dev/null | head -n 50 || true
command -v sha256sum >/dev/null 2>&1 && find "$DEST" -maxdepth 1 -type f -exec sha256sum {} \; 2>/dev/null || true

cat <<EOF
== Selesai ==
Backup di: $DEST
Simpan DI LUAR perangkat & repo publik. Jangan commit backup/firmware/secret.
Backup original paling aman: serial + bootrom + HiTool + partisi eMMC + XML + bootargs (docs/02, docs/05).
EOF
