#!/usr/bin/env bash
# 03-build-kernel.sh — kernel saja. TIDAK FLASH. Backup defconfig. Kernel vendor. Tanpa jaminan.
set -euo pipefail

KERNEL_DIR="${KERNEL_DIR:-}"
ARCH="${ARCH:-arm}"
CROSS_COMPILE="${CROSS_COMPILE:-}"   # mis. arm-linux-gnueabihf- ; verifikasi toolchain!
JOBS="${JOBS:-4}"

if [[ -z "$KERNEL_DIR" ]]; then
  echo "Set KERNEL_DIR=.../source/kernel/linux-3.18.y (atau 3.10.y; verifikasi)."
  exit 1
fi

cd "$KERNEL_DIR"
DEFCONFIG="arch/$ARCH/configs/hi3798mv100_defconfig"
[[ -f "$DEFCONFIG" ]] || { echo "defconfig tidak ketemu: $DEFCONFIG"; exit 1; }

cp -n "$DEFCONFIG" "$DEFCONFIG.bak-kit" || true
echo "backup defconfig -> $DEFCONFIG.bak-kit"

export ARCH
[[ -n "$CROSS_COMPILE" ]] && export CROSS_COMPILE

make hi3798mv100_defconfig
if [[ "${MENUCONFIG:-0}" == "1" ]]; then make menuconfig; fi
make -j"$JOBS" 2>&1 | tee -a kernel-build.log

echo
echo "Output kernel biasanya: arch/arm/boot/zImage / Image; modul; SDK mengemas hi_kernel.bin."
echo "**Tidak flash.** Verifikasi; backup; recovery; bootargs; driver/blob. Lihat docs/03, docs/05."
