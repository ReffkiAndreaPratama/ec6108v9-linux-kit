# Backup — wajib sebelum flashing

> **Tidak ada rollback penuh tanpa backup original dari unitmu.** **Jangan commit backup/firmware/
> key ke repo publik.** **No guarantee.** See `docs/02-backup-and-unlock.md`,
> `docs/06-recovery-brick.md`, `checklists/before-flash.md`, `recovery/`.

## Level backup
1. **Info read-only**: model/suffix, PCB/board (HD60), chipset, RAM, storage, Android/operator,
   `ro.*`, `/proc/cpuinfo`, `/proc/version`, `/proc/partitions`, `mount`, `df`, `dmesg`, serial log,
   `fastboot printenv`, `mmcinfo`, `version`, `getinfo`, `ID_WORD`, secure-boot output (**don't
   publish**). 
2. **User data**: `adb backup`, `adb pull /sdcard`, recovery backup, `nandroid`.
3. **Partitions eMMC** (paling aman): `fastboot`, `bootargs`, `recovery`, `deviceinfo`, `baseparam`,
   `pqparam`, `logo`, `fastplay`, `misc`, `factory`, `kernel`, `iptv_data`, `backup`, `cache`,
   `system`, `userdata`, `panelparam`, `...`; raw image per partisi; **XML**; `bootargs`; `mtdparts`;
   `blkdevparts`; **4G vs 8G; mdmo1d/mdmo1g; high-secure; no mix**.
4. **Original firmware**: `update.zip`, `update.img`, `upgrade/update.img`, `update.zip` in `backup`
   (`/dev/block/.../by-name/backup`, `recoverbackup`), original `fastboot`, `hi_kernel`, rootfs,
   `baseparam`, `pqparam`, `fastplay`, `logo`, `deviceinfo`, `bootargs`, `recovery`; **from your
   device first**; operator/Huawei/trusted second; **not bundled; no mix; no key**.
5. **Recovery copy**: `recovery/teasiu...`, `vendor/`, `partitions/`, **original backup**, **HiTool**
   (not bundled), **serial + bootrom + shorting**; **no guarantee.**

## Tools
- `adb`, `adb backup`, `adb pull`, `adb connect`, `nandroid`, recovery, `fastboot`, `dd read-only`,
  **HiTool `HiBurn` export image/upload**, `HiBurn`, `armbian-ddbr` (community Armbian; **can't
  rescue bootrom brick; no HiSilicon guarantee**), `make_ext4fs`, `fsck` read-only, `sha256sum`,
  `file`, `losetup` read-only. 
- `scripts/01-backup-android.sh`, `scripts/06-flash-precheck.sh`. 
- **`scripts` read-only; no auto `dd of=`, no auto flash.** 

## `dd` safety
**Only `dd if=<partition> of=<file>` read-only to backup. Never `dd if=... of=/dev/...` unless
backup + recovery + understanding + correct partition + not in production.** **`of=/dev/mmcblk0pN`
only community examples; no kit command.** 

## Storage
Save backup **di luar perangkat**; enough space; verify `sha256sum`; **private**; don't share
serial/MAC/keys; **not committed**; `.gitignore` `firmware/`, `backup-out/`, `*.ab`, `nandroid`,
images, `*.bin`, etc.; **`recovery/` community binaries intentionally committed separately, not
your backup.**

## After flashing
Backup again after success; verify boot/recovery; can restore; **no guarantee.**
