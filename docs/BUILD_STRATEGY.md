# AmberOS build strategy

## Initial direction

First identify the exact device build and determine whether the handset has a compatible Treble/vendor interface. Then select a known-compatible Android base. Do not select a GSI or newer Android branch solely because its filename says ARM A-only.

Before choosing a base, verify:
- Android release, SDK, build fingerprint and ABI list;
- Treble status and vendor interface/VNDK level;
- partition names and sizes on the exact C10 build;
- boot image format, kernel source/revision and defconfig;
- vendor HALs for camera, RIL/telephony, graphics, audio, sensors and power.

## What AmberOS will own

- Product branding, default configuration and overlay resources.
- Lightweight launcher and user-facing system components.
- Minimal default app set and optional app packages.
- Measured memory and background-process policy.
- Build metadata, packaging and release/test automation.

## What we initially preserve

- Bootloader chain and partition metadata.
- Device kernel and device tree until a reproducible compatible kernel build exists.
- Huawei/MediaTek vendor libraries and HALs needed for modem, camera, GPU, audio, sensors and power.
- Radio/modem firmware and device calibration partitions.

## Performance policy

Tune from measurements, not folklore. Do not disable thermal throttling, force unsafe CPU frequencies, disable fsync, blindly change I/O schedulers/mount flags, or use aggressive LMK values. Measure idle RAM, app relaunch latency, UI frame pacing, battery drain and thermal behavior before and after each change. Treat zRAM as a testable configuration, not a magic speed switch.

## Build host

The owner reports Windows and 8 GB RAM. This PC is suitable for ADB collection, source editing and lightweight checks. A full Android checkout/build is likely to exceed its practical RAM and storage budget. Use a sufficiently provisioned Linux host or a suitably configured self-hosted runner for actual ROM builds. Confirm current AOSP requirements and runner quotas before starting a large checkout.
