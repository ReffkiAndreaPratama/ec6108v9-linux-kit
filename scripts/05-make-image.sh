#!/usr/bin/env bash
# 05-make-image.sh — PLACEHOLDER JUJUR. Membuat image ext4 kosong. TIDAK FLASH. Verifikasi partisi!
set -euo pipefail

if [[ "${CONFIRM_IMAGE:-0}" != "1" ]]; then
  echo "Placeholder. Set CONFIRM_IMAGE=1 untuk membuat image kosong. **TIDAK FLASH.** Verifikasi partisi XML & size!"
  echo "Kamu masih harus mengisi rootfs (scripts/04-make-rootfs.sh) & memasang kernel/driver & flash MANUAL via HiTool."
  exit 0
fi

OUT="${1:-rootfs.img}"
SIZE="${SIZE:-512M}"   # VERIFIKASI size sesuai partisi! 4G vs 8G; system/userdata; XML!
ROOTFS_DIR="${ROOTFS_DIR:-rootfs}"

command -v truncate >/dev/null 2>&1 || { echo "truncate tidak ada"; exit 1; }
command -v mkfs.ext4 >/dev/null 2>&1 || { echo "mkfs.ext4 tidak ada"; exit 1; }

echo "Membuat $OUT size=$SIZE (kosong). **Tidak flash.** Sesuaikan partisi!"
truncate -s "$SIZE" "$OUT"
mkfs.ext4 -q "$OUT"
if [[ -d "$ROOTFS_DIR" ]]; then
  echo "Mengisi dari $ROOTFS_DIR..."
  # butuh loop mount root; sederhana; verifikasi; atau pakai genext2fs/e2tools
  mkdir -p /tmp/opencode/ec6108v9-mnt
  mount -o loop "$OUT" /tmp/opencode/ec6108v9-mnt
  cp -a "$ROOTFS_DIR/." /tmp/opencode/ec6108v9-mnt/
  sync
  umount /tmp/opencode/ec6108v9-mnt
fi
echo "Selesai $OUT. **Tidak flash.** Verifikasi; backup; recovery; partisi XML; HiTool manual."
