# Checklist — Variant check (SEBELUM apa pun)

Jangan flash sebelum menyelesaikan. Lihat docs/00-hardware.md.

- [ ] Model resmi **EC6108V9** (bukan "E6108V9" ketikan); cek kotak/label; FCC QISEC6108V9.
- [ ] **Suffix varian**: EC6108V9 / **EC6108V9A** / V93 / V94 / V97 / V9C / V9U / lain. *Catatan:*
  ____________
- [ ] **Chipset**: **HiSilicon Hi3798MV100** vs **Hi3796MV100** vs **Hi3798M** vs **Rockchip
  RK3128** vs lain. *Catatan:* ____________
- [ ] Bukti chipset: `cat /proc/cpuinfo`, `/proc/version`, props `ro.board.platform`,
  `ro.hardware`, `ro.product.*`, `ro.build.fingerprint`, **serial log**, **PCB**. *Catatan:*
  ____________
- [ ] **Board PCB**: **HD60** vs lain; **board revision**; silkscreen. *Catatan:* ____________
- [ ] **RAM**: 1 GB vs 2 GB. *Catatan:* ____________
- [ ] **Storage**: 4 GB vs 8 GB eMMC (+microSD). *Catatan:* ____________
- [ ] Android version (4.4.2?), **operator** (Ooredoo/China Telecom/...), **custom ROM** original.
  *Catatan:* ____________
- [ ] **Provider lock**? (perlu unlock?) **secure boot/signature**? **tidak dijamin.**
- [ ] Firmware **cocok persis** model/suffix/board/operator/storage/chipset (tidak campur).
- [ ] **Jalur yang dipilih**: A) Android root/custom ROM; atau B) **Linux HiSilicon** (butuh
  TTL+shorting+HiTool+SDK+backup); **atau** varian Rockchip EC6108V9A rute berbeda.
- [ ] Kamu **sadar** tidak ada image Armbian resmi; risiko brick; garansi hangus; patuhi operator;
  **tidak dijamin**.
