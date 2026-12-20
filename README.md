# AmberOS Extreme Edition — Huawei DRA-LX5

**Current status: project scaffold / device-audit stage. This repository does not contain a flashable ROM.**

AmberOS is a device-specific Android ROM project for Huawei Y5 Lite 2018, model DRA-LX5 (community codename: `dura`). The target is a responsive, stable daily-driver build for a low-memory device while preserving telephony, Wi-Fi, Bluetooth, camera, audio, sensors, charging and suspend.

## Target reported by the device owner

- Model: Huawei DRA-LX5
- Current build: `DRA-LX5 1.0.0.156(C10)`
- UI / Android: EMUI 8.0.0 / Android 8.1 Go (to be confirmed by ADB)
- SoC: MediaTek MT6739
- RAM / storage: 1 GB / 16 GB
- Target userspace: 32-bit ARM / ARMv7-A, A-only (must be verified on the handset)
- Device codename used by the public TWRP tree: `dura`

## Safety and privacy

1. No flashing, formatting, unlocking, GPT changes, preloader changes, or partition writes during the audit stage.
2. Never commit IMEI, serial number, product ID, modem calibration, NVRAM/NVDATA, account data, private keys, or full device backups.
3. Do not upload stock firmware or proprietary vendor blobs unless their redistribution rights and privacy implications are understood.
4. Keep a verified stock recovery route and backups before any later write operation.
5. An image is not installable until the exact model, build, partition map, boot image format and vendor interface have been verified.
6. Never describe a build as bug-free before the complete hardware and stability test matrix passes.

**Repository visibility:** this repository is currently public. Keep it free of private device dumps and credentials. Change visibility in GitHub settings if you prefer the project itself to be private.

## Repository map

- `config/amberos-target.env` — target declaration; metadata only.
- `device/huawei/dura/` — device integration notes; not yet a complete Android device tree.
- `vendor/huawei/dura/README.md` — policy for proprietary components; no binaries included.
- `docs/` — research, architecture decisions, safety gates and test plan.
- `scripts/validate_project.py` — static target checks.
- `scripts/windows/` — read-only Windows host/device diagnostics.
- `.github/workflows/project-validation.yml` — lightweight CI; does not compile Android.

## First local step (Windows)

1. Install Android SDK Platform-Tools from the official Android developer site.
2. Enable USB debugging on the phone and connect it.
3. Approve the USB debugging RSA prompt.
4. In PowerShell, from the repository directory, run:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\windows\collect-device-info.ps1
```

The script collects non-secret build properties, memory summary, filesystem capacity and partition names where Android permits read access. Review the report locally before sharing it. Do not commit the generated `device-audit/` directory.

## Engineering principle

“Own OS” means our own product configuration, system apps, UI, defaults, services and measured performance policy on a compatible Android base. We will initially preserve required Huawei/MediaTek kernel, firmware, HAL and proprietary driver components. Rewriting the modem, GPU driver and all hardware support from zero is not a realistic first milestone.

The first milestone is accurate device identification and a reproducible recovery plan—not a flashable ZIP.
