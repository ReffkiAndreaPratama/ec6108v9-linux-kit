# Partitions

**Pakai XML partisi eMMC yang benar untuk board & storage unitmu (4G vs 8G! HD60!).** Salah XML =
salah `Start/Length` = brick risk. **Backup original dulu.** `SelectFile` path Windows harus
disesuaikan. `Sel="1"` vs `Sel="0"`. **Jangan flash kalau tidak paham.**

## File di folder ini
- `ec6108v9-4g-eMMC.xml` — **salinan verbatim** dari `teasiu/huawei-ec6108v9`
  (`huawei-ec6108v9` 4G; `FlashType=emmc`; `SelectFile="C:\...\emmc-4g\..."`; `Sel`; `Start`;
  `Length`; `userdata Length="-"`; encoding GB2312). **4G only; verifikasi; sesuaikan `SelectFile`.**
- `ec6108v9-4g-eMMC.xml.template` — **template** dengan placeholder untuk **kamu isi** sesuai PCB/
  storage; **bukan** siap pakai. **Jangan pakai tanpa verifikasi.**
- `emmc_partitions.xml` (upstream `glinuz/hi3798mv100`, kalau sudah di-vendor) — varian; verifikasi.

## Partisi umum (contoh; verifikasi `/proc/partitions`, XML, board!)
```
fastboot recovery bootargs deviceinfo baseparam pqparam logo fastplay misc factory kernel
iptv_data backup cache system userdata (+...)   [4G vs 8G ukuran bisa beda!]
```

## Sebelum pakai XML
- [ ] Varian & board & **4G/8G** benar; `SelectFile` disesuaikan; `Sel` benar; `Start/Length`
  benar; backup original; kamu paham; **HiTool**; serial; recovery; **jangan flash sembarang**.
- Lihat docs/05-flashing.md, docs/06-recovery-brick.md, checklists/before-flash.md.

## Lisensi
`ec6108v9-4g-eMMC.xml` salinan verbatim dari upstream **teasiu/huawei-ec6108v9**; **lisensi tidak
selalu jelas; tidak di-re-lisensi; risiko sendiri.** Template kit ini lisensi `LICENSE`. Lihat
NOTICE.md.
