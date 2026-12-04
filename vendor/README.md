# Vendor

Proyek komunitas upstream. **Tidak di-re-lisensi.** Hormati lisensi upstream. **Tidak berafiliasi.**
Sumber publik; **tidak dijamin**; verifikasi. Sebagian repo besar/SDK bisa tidak ikut di-push;
pakai **git submodule** atau clone upstream manual kalau kit ini di-push ke GitHub.

## `huawei-ec6108v9` (teasiu)
Salinan `teasiu/huawei-ec6108v9` (tanpa `.git`). 4G TTL brick rescue. Lihat upstream & `NOTICE.md`.

## `hi3798mv100` (glinuz) — *sedang dikumpulkan / pending*
`glinuz/hi3798mv100`: kernel + U‑Boot + Ubuntu rootfs + **HiSTBLinuxV100R005C00SPC041B020** SDK.
**Sangat besar.** Kalau tidak ikut, clone manual: `git clone https://github.com/glinuz/hi3798mv100`.
Lisensi upstream; **tidak di-re-lisensi**; proprietary blob; **tidak dijamin**.

## `HiSTB` (lucamot) — *sedang dikumpulkan / pending*
`lucamot/HiSTB` turunan. Sama catatan. Clone manual kalau tidak ikut.

## Submodule alternatif (kalau push ke GitHub)
```bash
git submodule add https://github.com/teasiu/huawei-ec6108v9 vendor/huawei-ec6108v9
git submodule add https://github.com/glinuz/hi3798mv100 vendor/hi3798mv100
git submodule add https://github.com/lucamot/HiSTB vendor/HiSTB
```
Submodule menunjuk upstream (tidak copy contents); **tidak di-re-lisensi**; **clone `--recursive`**;
SDK besar; **tidak dijamin**.
