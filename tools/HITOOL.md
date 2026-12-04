# HiTool / HiBurn — proprietary HiSilicon tool; **NOT bundled**

> **Kami mengumpulkan link/petunjuk, bukan binary.** **Tidak bisa menyertakan HiTool/HiBurn karena
> proprietary & sumber/tidak lisensi tidak terverifikasi.** **Jangan pakai mirror tidak tepercaya;
> jangan "crack"; verifikasi checksum; pakai Windows/VM; hati‑hati malware.** **No warranty.**

## Nama & versi yang muncul di sumber publik (tidak dijamin; tidak disertakan)
- **HiTool** (`HiTool.exe`), **HiTool v5.3.1.2**, **HiTool v5.3.12**, **HiTool v5.3.2**, **HiTool‑STB‑5.3.12**, **HiTool‑STB‑5.3.12 Tools.zip**, **HiTool‑HM‑5.4.9‑win32‑x86_64**, **HiTool‑5.3.1.2‑OV**, **HiTool‑BVT‑5.0.58**, **HiTool‑BVT‑X.X.X.zip**, `HiTool‑BVT‑5.3.12`, `HiTool` inside **`$SDK_DIR/tools/windows/HiTool`**, `HiTool.rar`, `HiTool.zip`, `hitool`, `HiTool` Linux variant (community; **not verified**).
- **HiBurn** (`HiBurn.exe`, `hiburn`), **HiBurnTool**, **HiBurnTool_v3.1**, `HiBurn.zip`, **BurnTool**, **BurnTool.exe**, **ToolPlatform**, **HiPro_USB**, **HiIVE**, **PQTool**, **HiReg**, **HiFastplay**, **HiLoader**, **HiDebugger**, **mkbootargs**, `hiburn` open-source (**different!**).
- **HiSilicon proprietary & confidential**; docs say no copying; some community mirrors `免费软件`/`free` but **not re-licensed**; some require payment/ads/password; **1/47 VirusTotal warning on one mirror**; **no checksum verified; no official stable direct link; not included**.

## Where to get (verify!)
- **From SDK** (most defensible): `glinuz/hi3798mv100` / `lucamot/HiSTB` / `yuzhongbin/HiSTB` / `QGB/hi3796mv100` / `HiSTBLinuxV100R005C00SPC041B020` / `HiSTBLinuxV100R005C00SPC050` / `HiSTBLinuxV100R005C00SPC060`, path `tools/windows/HiTool` or `tools/windows/HiTool/HiTool-BVT-X.X.X.zip`. **Not re-licensed by kit; verify.**
- **HiSilicon official** https://www.hisilicon.com ; https://docs.hisilicon.com ; `support@hisilicon.com`; **contact vendor; no license guarantee; no key**.
- **Community mirrors found (UNOFFICIAL, UNVERIFIED, not recommended; not bundled)** e.g. `xitongzhijia`, `pcsoft`, `szjytx`, `mediafire`, `archive.org`, `gitcode`, `CSDN`, `16rd`, `AtomGit`. **No direct stable link; no checksum; no license; no malware guarantee; no key.** 
- **Open-source `OpenHisiIpCam/hiburn`** https://github.com/OpenHisiIpCam/hiburn **MIT**, Python, TFTP/serial automation, **RAM-only**, **not Huawei HiBurn**, not EC6108V9 proof; **not bundled**.
- **`teasiu/huawei-ec6108v9`** says `相关工具见附录的资源` / appendix tools; **appendix not included; no license; no guarantee.**
- **HiNas `histb.com`** says `华为hitool刷机软件 windows版无需安装`; **tool not included; no license; no guarantee.**

## Docs (link only; proprietary; no copying)
- **HiBurn 工具使用指南** `HiBurn 工具使用指南.pdf`, version 00B09, HiSilicon **proprietary & confidential; no copy; no warranty**; `docs.hisilicon.com`/upstream. 
- **BurnTool 工具使用指南** HiSilicon `docs.hisilicon.com`; `BurnTool-Dfu`, `HiBurn`, `HiPro`, `ToolPlatform`; **not HiTool-STB; no license; no copying.**
- **HiTool 工具平台 使用指南**, **HiLoader 升级包制作**, **HiFastplay**, **量产烧写**, **HiReg**, **HiDebugger**, `HiTool-BVT`; **not bundled.**
- **USB driver**: `HiUSBurn`, Zadig `zadig.akeo.ie`, `bootrom_sel=1`, `USB_BOOT`; **Windows 7+**, `Win10`, etc.; **verify; no key.**

## Basic usage (not complete; verify docs!)
1. **Backup original first** (docs/02, backup/); know **4G vs 8G**, **mdmo1d/mdmo1g**, **high-secure `(CA)` vs not**, **NAND vs eMMC**, **no mix**.
2. Windows PC + driver; **don't close other serial terminals**; 3.3V TTL + USB; **shorting J16/J15+J16 verify**; bootrom download; power cycle sequence.
3. Open `HiTool.exe`; select chip **Hi3798MV100**; choose **HiBurn**; choose serial/USB/network; select **partition XML** (`ec6108v9-4g-eMMC.xml`, `emmc_partitions.xml`; **4G vs 8G**; adjust `SelectFile`; `Sel`); choose correct files (`fastboot-burn.bin`/`fastboot.bin`, `bootargs.bin`, `recovery.img`, `deviceinfo`, `baseparam.bin`, `pqparam`, `fastplay`, `logo.img`, `hi_kernel.bin`, rootfs, etc.); verify; **don't flash blindly**.
4. **Recovery** `teasiu/huawei-ec6108v9`; **original backup**; **don't remove U-Boot without recovery**; **don't cabut power**; **no guarantee**.
5. `mkbootargs -s 1M -r bootargs.txt -o bootargs.bin`; `make prebuilts`; adjust `emmc_partitions.xml` + `bootargs` together; **no key**.

## Hard rules
- **Not bundled.** **No crack.** **No key.** **No unlock.** **No secure-boot bypass.** **No guarantee.** **Backup.** **No untrusted mirror.** **Check checksum.** **Windows/VM.** **Own risk.**
