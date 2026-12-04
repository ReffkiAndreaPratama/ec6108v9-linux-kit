#!/usr/bin/env bash
# 00-check-env.sh — read-only: cek tool build host. Tidak menulis/flash.
set -euo pipefail

need() { command -v "$1" >/dev/null 2>&1 && echo "OK   $1" || echo "MISS $1"; }

echo "== Basic =="
need git; need gcc; need g++; need make; need flex; need bison; need bc; need lzma
need python3; need perl; need wget; need curl; need cpio; need rsync; need kmod; need gawk; need sed
echo "== ARM/rootfs =="
need qemu-arm-static || true
command -v qemu-arm-static >/dev/null 2>&1 || command -v qemu-arm >/dev/null 2>&1 || echo "MISS qemu-arm-static"
need debootstrap || true
need multistrap || true
need qemu-debootstrap || true
echo "== Serial =="
need minicom || true; need screen || true; need picocom || true
echo "== Android =="
need adb || true; need fastboot || true
echo
echo "Catatan: HiTool/HiBurn (Windows, proprietary) TIDAK bundled; build host ARMv7 armhf; kernel vendor."
echo "Cek lisensi/SDK; jangan pakai tool tidak tepercaya. Lihat docs/01-tools.md."
