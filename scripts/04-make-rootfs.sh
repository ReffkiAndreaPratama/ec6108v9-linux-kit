#!/usr/bin/env bash
# 04-make-rootfs.sh — debootstrap armhf rootfs. TIDAK FLASH. Butuh root+network. Tanpa jaminan.
set -euo pipefail

ROOTFS="${1:-rootfs}"
SUITE="${SUITE:-xenial}"          # contoh komunitas Ubuntu 16.04; pilih rilis cocok kernel vendor
MIRROR="${MIRROR:-http://ports.ubuntu.com/ubuntu-ports}"
ARCH="armhf"
QEMU="${QEMU:-/usr/bin/qemu-arm-static}"

if [[ "${EUID:-$(id -u)}" -ne 0 ]]; then echo "Jalankan sebagai root (sudo)."; exit 1; fi
command -v debootstrap >/dev/null 2>&1 || { echo "debootstrap tidak ada."; exit 1; }
[[ -x "$QEMU" ]] || { echo "qemu-arm-static tidak ketemu di $QEMU"; exit 1; }

mkdir -p "$ROOTFS"
debootstrap --arch="$ARCH" --foreign "$SUITE" "$ROOTFS" "$MIRROR"
cp "$QEMU" "$ROOTFS/usr/bin/"
chroot "$ROOTFS" /debootstrap/debootstrap --second-stage

# minimal konfigurasi (sesuaikan!)
echo "nameserver 8.8.8.8" > "$ROOTFS/etc/resolv.conf" 2>/dev/null || true
echo "127.0.0.1 localhost" > "$ROOTFS/etc/hosts" 2>/dev/null || true

cat <<EOF
Rootfs di $ROOTFS (armhf, $SUITE).
Lanjut manual (chroot + qemu-arm-static):
  chroot $ROOTFS
  # pasang kernel vendor + modul + driver/blob HiSilicon; pasang ssh; user; fstab (eMMC/USB; root device sesuai bootargs); apt sumber armhf cocok
**Tidak flash.** Kernel vendor ~3.10/3.18; tidak semua hardware; tidak ada jaminan. Lihat docs/03.
EOF
