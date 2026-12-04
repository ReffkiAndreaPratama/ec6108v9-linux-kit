# Shorting points — J16 / J15+J16 (bootrom download)

> **Hanya untuk masuk bootrom download mode pada board HiSilicon EC6108V9/HD60.** **Titik bisa
> beda antar board revision!** **Verifikasi di PCB kamu. Jangan shorting titik lain** (power,
> reset, eMMC, pin CPU, UART, 5V/12V). **Jangan shorting kalau tidak yakin.**

## Board
- **EC6108V9 HiSilicon**; board umum **HD60**. (EC6108V9A Rockchip board lain; **jangan pakai panduan
  ini**! Varian lain beda.)

## Sumber komunitas menyebut
- **"shorting J16 to unlock bootrom"**, lalu **power on + USB ke PC**;
- **"J15J16 shorted"** / **"J16 short-circuit"** / **"short J15 + J16"** untuk **forced flashing**;
- paket komunitas **"J16 short-circuit ... forced flashing"**;
- **HD60 board needs shorting J16 test point to unlock bootrom lock**;
- ada juga contoh komunitas **"shorting J15J16"** pada varian C 4.4.2.
*(Sumber komunitas; **tidak semua** menyebut titik sama; **verifikasi**.)*

## Prosedur aman
1. **Matikan listrik**; **lepas power**; pastikan kapasitor; tidak shorting dulu.
2. **Identifikasi** titik J16 / J15+J16 pada silkscreen/PCB; foto; bandingkan sumber; **jangan
   shorting sembarang**.
3. **Shorting** hanya **J16** (atau **J15+J16** sesuai instruksi board) dengan tweezer/kabel tipis.
4. **Sambung USB** PC; **nyalakan power**; **lepas shorting** setelah masuk mode / tool mendeteksi;
   ikuti instruksi **HiTool/HiBurn**. **Jangan cabut power saat menulis.**
5. Kalau gagal: lepas power; pastikan titik; serial log; driver; USB port; **jangan coba shorting
   titik lain**; **jangan memaksa**; **berhenti & verifikasi**.

## Lisensi/sumber
Info dari sumber komunitas publik; **tidak dijamin**; **tidak berafiliasi**. Foto titik (mis.
`hi3798mv100-ec6109.jpg`, `hit00l-burn.png`) ada di upstream `glinuz/hi3798mv100`/`lucamot/HiSTB`;
**verifikasi di PCB kamu**. **Tidak menyertakan garansi.**
