#!/usr/bin/env bash
# verify-device.sh — READ-ONLY. Kumpulkan info varian/chipset. Tidak menulis/flash.
# Kalau tidak ada adb, print instruksi serial/PCB. Lihat checklists/variant-check.md.
set -uo pipefail

echo "=== verify-device (read-only) ==="

if command -v adb >/dev/null 2>&1; then
  if adb devices 2>/dev/null | grep -qw device; then
    echo "--- adb device detected ---"
    for f in /proc/cpuinfo /proc/version; do
      echo "### adb shell cat $f"; adb shell cat "$f" 2>/dev/null || true
    done
    for p in ro.board.platform ro.hardware ro.product.model ro.product.device ro.product.name \
             ro.build.fingerprint ro.build.version.release ro.product.manufacturer; do
      printf '%s=' "$p"; adb shell getprop "$p" 2>/dev/null | tr -d '\r' || true
    done
    echo "### /proc/partitions"; adb shell cat /proc/partitions 2>/dev/null || true
    echo "### mount"; adb shell mount 2>/dev/null || true
    echo "### df -h"; adb shell df -h 2>/dev/null || true
  else
    echo "adb tersedia tapi tidak ada device. `adb devices`."
  fi
else
  echo "adb tidak ditemukan."
fi

cat <<'EOF'

--- Manual (read-only) ---
* PCB: model/suffix, nomor board (HD60?), silkscreen, titik shorting (J16/J15+J16), 4G/8G, RAM.
* Serial TTL 3.3V 115200 8N1 GND; log boot; `CPU: Hi3798Mv100`/lain; `DDR Size`; `Chip Size`.
* Android: `cat /proc/cpuinfo`; `getprop ro.board.platform`; `ro.product.*`; `ro.build.fingerprint`.
* Verifikasi: Hi3798MV100 vs Hi3796MV100; EC6108V9A=Rockchip RK3128; varian lain; operator lock.
* JANGAN flash sebelum backup + recovery + variant check. Lihat checklists/variant-check.md.
EOF

echo "=== done (read-only) ==="
