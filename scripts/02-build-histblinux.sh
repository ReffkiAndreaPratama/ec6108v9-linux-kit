#!/usr/bin/env bash
# 02-build-histblinux.sh — clone SDK komunitas + build. TIDAK FLASH. Tanpa jaminan.
# Build hanya kalau CONFIRM_BUILD=1. SDK & lisensi upstream; verifikasi. ARMv7 armhf; kernel vendor.
set -euo pipefail

SDK_REPO="${SDK_REPO:-https://github.com/glinuz/hi3798mv100}"
SDK_DIR="${SDK_DIR:-vendor/hi3798mv100}"
SDK_NAME="${SDK_NAME:-HiSTBLinuxV100R005C00SPC041B020}"
TARGET="hi3798mv100"
WORK="${WORK:-$(pwd)}"

echo "SDK repo: $SDK_REPO -> $SDK_DIR"

if [[ ! -d "$SDK_DIR/.git" && ! -d "$SDK_DIR/$SDK_NAME" ]]; then
  if [[ "${CONFIRM_CLONE:-0}" == "1" ]]; then
    git clone --depth 1 "$SDK_REPO" "$SDK_DIR"
  else
    echo "SDK tidak ada. Set CONFIRM_CLONE=1 untuk clone, atau letakkan SDK di $SDK_DIR."
    echo "Atau pakai SDK resmi HiSilicon. Verifikasi lisensi. Tidak auto."
  fi
fi

# Locate SDK path
if [[ -d "$SDK_DIR/$SDK_NAME" ]]; then SDK_PATH="$SDK_DIR/$SDK_NAME"; else SDK_PATH="$SDK_DIR"; fi
echo "SDK_PATH=$SDK_PATH"

KERNEL_DIR="$SDK_PATH/source/kernel"
if [[ -d "$KERNEL_DIR/linux-3.18.y" ]]; then K="$KERNEL_DIR/linux-3.18.y"; elif [[ -d "$KERNEL_DIR/linux-3.10.y" ]]; then K="$KERNEL_DIR/linux-3.10.y"; else K=""; fi
echo "kernel dir candidate: ${K:-<not found; verify>}"

if [[ -n "$K" && -f "$K/arch/arm/configs/hi3798mv100_defconfig" ]]; then
  cp -n "$K/arch/arm/configs/hi3798mv100_defconfig" "$K/arch/arm/configs/hi3798mv100_defconfig.bak-kit" || true
  echo "defconfig backup attempted -> hi3798mv100_defconfig.bak-kit"
fi

echo
echo "Contoh (jalankan manual; verifikasi!):"
echo "  cd \"$SDK_PATH\""
echo "  sh server_install.sh   # atau apt-get install gcc make gettext bison flex bc zlib1g-dev libncurses5-dev lzma"
echo "  cp configs/$TARGET/hi3798mdmo1g_hi3798mv100_cfg.mak ./cfg.mak   # sesuaikan 1g/2g, eMMC, board"
echo "  source ./env.sh"
echo "  make menuconfig"
echo "  make build -j4 2>&1 | tee -a buildlog.txt"
echo "Output contoh: out/$TARGET/{fastboot-burn.bin,bootargs.bin,hi_kernel.bin}"
echo

if [[ "${CONFIRM_BUILD:-0}" == "1" ]]; then
  echo "CONFIRM_BUILD=1 -> building..."
  ( cd "$SDK_PATH"
    [[ -x server_install.sh ]] && sh server_install.sh || true
    [[ -f "configs/$TARGET/hi3798mdmo1g_hi3798mv100_cfg.mak" ]] && cp -n "configs/$TARGET/hi3798mdmo1g_hi3798mv100_cfg.mak" ./cfg.mak || true
    # shellcheck disable=SC1091
    [[ -f env.sh ]] && source ./env.sh || true
    make build -j4 2>&1 | tee -a buildlog.txt
  )
else
  echo "Tidak build. Set CONFIRM_BUILD=1 untuk build. **TIDAK FLASH.** Verifikasi defconfig/SDK/lisensi."
fi

echo "Selesai. **Tidak flashing.** Lihat docs/03-build-linux.md, docs/05-flashing.md, docs/06-recovery-brick.md."
