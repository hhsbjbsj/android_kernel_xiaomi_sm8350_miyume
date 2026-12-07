# Xiaomi SM8350 (Lahaina) Clean Linux 6.12 Kernel (`android16-6.12`)

Clean, Root-free **Linux `6.12.97`** (`android16-6.12` Android Common Kernel) port for Xiaomi SM8350 devices maintained by MiYume.

## Supported Devices

| Device | Marketing Name | Defconfig | Camera Stack | Status |
| :--- | :--- | :--- | :--- | :--- |
| **`venus`** | Xiaomi Mi 11 | `venus_defconfig` | `techpack/camera_venus` | Cloud CI compiled (`Image.gz` + `modules` + AnyKernel3) |
| **`star` / `mars`** | Xiaomi Mi 11 Ultra / Pro | `star_defconfig` | `techpack/camera_star` | Cloud CI compiled (`Image.gz` + `modules` + AnyKernel3) |
| **`haydn`** | Redmi K40 Pro / Pro+ | `haydn_defconfig` | `techpack/camera_venus` | Cloud CI compiled (`Image.gz` + `modules` + AnyKernel3) |

> **Important Testing Notice**: All three device targets compile and link cleanly (`0` errors, `Image.gz` + `modules` + AnyKernel3 zip) in GitHub Actions CI, but **real-device boot and peripheral testing have not yet been performed**. Please back up your stock `boot.img` before flashing and collect `pstore`/`ramoops`/`dmesg` logs if debugging boot issues.

## Key Features

- **Kernel Base**: Google Android Common Kernel `android16-6.12` (**Linux `6.12.97`**)
- **Clean Root-Free Base**: Completely stripped of SukiSU/KernelSU and prebuilt `.ko` modules so maintainers can cleanly integrate official **`susfs4ksu` (`gki-android16-6.12`)**, BakaSU, or KernelSU Next.
- **MiYume AOSP / MIUI Dual-Compatibility Patches**:
  - `security/selinux/ss/services.c`: `venus_dynamic_fps_context` (adapted for 6.12 `wildcard` genfs matching)
  - `techpack/audio/asoc/msm-dai-q6-v2.c`: AOSP `qcom,msm-mi2s-lines` device-tree fallback
  - `drivers/media/rc/`: Coexistence of generic AOSP `ir-spi-led` and Xiaomi MIUI `xiaomi/` IR drivers
  - AOSP UDFPS support (`fts_spi` `fod_status = 1` + `dsi_panel` `fod_hbm`/`fod_ui` sysfs hooks)
- **Multi-Device SM8350 6.12 Backport**:
  - Backported SM8350/Lahaina BSP from `hushangda`'s 6.18 Venus tree onto `android16-6.12`
  - Ported `techpack/camera_star`, `qti_battery_charger` (+ `CONFIG_BQ2597X`), `qcom-hv-haptics`, `focaltech_spi`, `fpc_tee`, and `mi_thermal_interface` to Linux 6.12 APIs
  - `CONFIG_CFI_PERMISSIVE=y` enabled for vendor module/HAL compatibility; `CONFIG_DEBUG_INFO_NONE=y` so standard Ubuntu LLVM/Clang 19 builds work out of the box without custom `pahole`.

## Local Build Instructions

Requires Clang/LLVM 19+ (`clang`, `ld.lld`, `llvm-ar`, `llvm-nm`, `llvm-objcopy`, `llvm-strip`) and standard Linux kernel build tools (`bc`, `bison`, `flex`, `libssl-dev`, `libelf-dev`, `python3`, `kmod`).

```bash
# Build for venus (Xiaomi 11), star (Xiaomi 11 Ultra/Pro), or haydn (Redmi K40 Pro/+)
./build_device.sh venus
# ./build_device.sh star
# ./build_device.sh haydn
```

Output image will be at `out_<device>/arch/arm64/boot/Image.gz`.

## Credits

- **Google Android Common Kernel** (`android16-6.12`)
- **[hushangda/android_kernel_xiaomi_sm8350_venus](https://github.com/hushangda/android_kernel_xiaomi_sm8350_venus)** for the SM8350 6.x BSP bringup reference
- **[MiYume0721/android_kernel_xiaomi_sm8350_miyume](https://github.com/MiYume0721/android_kernel_xiaomi_sm8350_miyume)** for the multi-device SM8350 configs and AOSP/MIUI compatibility patches
