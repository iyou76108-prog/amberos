# DRA-LX5 device facts and confidence

| Item | Current understanding | Confidence / next action |
|---|---|---|
| Model | Huawei Y5 Lite 2018, DRA-LX5 | Owner-reported; confirm with ADB |
| Build | 1.0.0.156(C10) | Owner-reported; confirm build ID and fingerprint |
| UI / Android | EMUI 8.0.0 / Android 8.1 Go | EMUI reported; Android release must be read from the phone |
| SoC | MediaTek MT6739 | Public DRA-LX5 recovery/device references |
| RAM / storage | 1 GB / 16 GB | Public device reference; confirm on handset |
| Codename | `dura` | Used by public DRA-LX5 TWRP tree |
| Userspace ABI | ARMv7-A / 32-bit | Public recovery BoardConfig sets `TARGET_ARCH := arm`, `armv7-a` |
| GSI class | ARM A-only is a candidate target | Must verify Treble, VNDK and vendor compatibility on this exact build |
| Kernel | Linux 4.4 family indicated by public recovery build tree | Exact source, defconfig and C10 compatibility are not validated |
| Bootloader | Unlock status unknown | Do not assume unlock is possible |

## Architecture caution

The MT6739 uses Cortex-A53 CPU cores and has ARMv8-capable hardware. That does not prove that the installed firmware is 64-bit. The public `dura` recovery configuration targets 32-bit `armv7-a`. Do not substitute `arm64` images or images for related Huawei variants such as DRA-LX2 / DUA-L22.

## Public reference

`https://github.com/mahdi-salimi05/omni_device_huawei_dura-twrp`

This is a TWRP/recovery device tree, not a complete Android ROM tree. It provides useful board and partition clues but does not prove that an Android ROM will boot on build 1.0.0.156(C10).
