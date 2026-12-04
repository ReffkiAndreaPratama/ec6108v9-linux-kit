#!/usr/bin/env bash
# 06-flash-precheck.sh — DRY-RUN. Tidak menulis/flash. Tidak memanggil HiTool/HiBurn. Tanpa jaminan.
set -euo pipefail

ok=1
say(){ echo "$1"; }
needfile(){ if [[ -f "$1" ]]; then say "OK  file $1"; else say "MISS file $1"; ok=0; fi; }

echo "== flash-precheck (dry-run) =="

# variant
say "* Variant check selesai? checklists/variant-check.md (EC6108V9 HiSilicon Hi3798MV100 vs EC6108V9A Rockchip; board HD60; 4G/8G; RAM; operator; secure boot)."
# backup
if [[ -d "${BACKUP_DIR:-firmware}" ]] || [[ -d backup-out ]]; then say "OK  backup dir exists"; else say "MISS backup (firmware/ or backup-out/); docs/02"; ok=0; fi
say "* Backup original + partisi + bootargs + recovery? docs/02, docs/06."

# serial
say "* Serial TTL 3.3V 115200 GND TX<->RX; shorting J16/J15+J16 verified; **not 5V/12V**; recovery ready. hardware/."

# tool
if command -v wine >/dev/null 2>&1 || command -v wine64 >/dev/null 2>&1; then say "OK  wine present (Windows HiTool needs Windows/VM; not bundled)"; else say "* HiTool v5.3.2 / HiBurnTool (Windows, proprietary, **not bundled**); serial+USB driver."; fi

# XML
XML="${XML:-}"
if [[ -n "$XML" ]]; then needfile "$XML"; command -v xmllint >/dev/null 2>&1 && xmllint --noout "$XML" && say "OK  XML well-formed" || say "* xmllint not available or XML invalid; verify"; else say "* Set XML=partitions/ec6108v9-4g-eMMC.xml (4G) verified (not template!); SelectFile adjusted."; fi

# files
for f in "${UBOOT:-}" "${BOOTARGS:-}" "${KERNEL:-}"; do [[ -n "$f" ]] && needfile "$f" || true; done
say "* Files: fastboot-burn.bin/fastboot.bin, bootargs.bin, hi_kernel.bin, rootfs, baseparam, pqparam, fastplay, logo, deviceinfo, recovery."

# recovery
say "* Recovery: recovery/teasiu-huawei-ec6108v9 + vendor + original backup. docs/06."

echo
if [[ "$ok" == "1" ]]; then echo "DRY-RUN basic checks passed. **Still NOT safe to flash.** You confirm manually. **No flashing performed.**"; else echo "Some checks missing. **Do not flash.** See checklists/before-flash.md."; fi
echo "Kamu yang menjalankan HiTool/HiBurn manual setelah **backup + recovery + konfirmasi**. Tidak dijamin."
