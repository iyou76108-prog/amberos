# Device integration: Huawei DRA-LX5 (`dura`)

Status: research scaffold, not a complete Android device tree.

Reference: https://github.com/mahdi-salimi05/omni_device_huawei_dura-twrp

That repository is a TWRP device tree. It provides clues about the board, partition names and recovery build configuration. It is not a complete ROM tree and does not prove that a ROM for DRA-LX5 build 1.0.0.156(C10) will boot.

Before adding product makefiles or BoardConfig values, confirm the phone's exact fingerprint, Treble/VNDK state, partition map, boot image format, kernel source and vendor interface. Do not copy partition sizes or flash commands from an older C10 build without verifying them on this phone.
