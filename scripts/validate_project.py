#!/usr/bin/env python3
"""Static validation for the AmberOS project scaffold; never builds or flashes Android."""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
CONFIG = ROOT / "config" / "amberos-target.env"
REQUIRED_FILES = (
    "README.md",
    "config/amberos-target.env",
    "docs/DEVICE_FACTS.md",
    "docs/BUILD_STRATEGY.md",
    "docs/BOOTLOADER_AND_RECOVERY.md",
    "docs/TEST_PLAN.md",
    "device/huawei/dura/README.md",
    "vendor/huawei/dura/README.md",
)
EXPECTED = {
    "PRODUCT_MODEL": "DRA-LX5",
    "PRODUCT_DEVICE": "dura",
    "TARGET_BOARD_PLATFORM": "mt6739",
    "TARGET_ARCH": "arm",
    "TARGET_ARCH_VARIANT": "armv7-a",
    "TARGET_CPU_ABI": "armeabi-v7a",
}


def parse_env(path: Path) -> dict[str, str]:
    values: dict[str, str] = {}
    for number, raw in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        if "=" not in line:
            raise ValueError(f"{path}:{number}: expected KEY=VALUE")
        key, value = line.split("=", 1)
        key, value = key.strip(), value.strip()
        if not key:
            raise ValueError(f"{path}:{number}: empty key")
        values[key] = value
    return values


def main() -> int:
    errors: list[str] = []
    for relative in REQUIRED_FILES:
        if not (ROOT / relative).is_file():
            errors.append(f"missing required file: {relative}")

    if not CONFIG.is_file():
        errors.append("missing target configuration")
    else:
        try:
            values = parse_env(CONFIG)
            for key, expected in EXPECTED.items():
                if values.get(key) != expected:
                    errors.append(
                        f"{key}: expected {expected!r}, got {values.get(key)!r}"
                    )
            if values.get("OWNER_REPORTED_BUILD") != "DRA-LX5_1.0.0.156_C10":
                errors.append("owner-reported build metadata mismatch")
        except (OSError, ValueError) as exc:
            errors.append(str(exc))

    # Do not let common raw device dumps or identity data enter the repository.
    forbidden = {
        "nvram.bin", "nvdata.img", "proinfo.img", "imei.txt",
        "serial.txt", "persist.img", "modemst1.img", "modemst2.img",
    }
    for path in ROOT.rglob("*"):
        if path.is_file() and path.name.lower() in forbidden:
            errors.append(f"forbidden device-specific dump: {path.relative_to(ROOT)}")

    if errors:
        print("AmberOS validation: FAILED")
        for error in errors:
            print(f" - {error}")
        return 1

    print("AmberOS validation: PASSED")
    print("Target metadata: DRA-LX5 / dura / MT6739 / ARMv7-A")
    print("This is metadata validation only; no Android build or flash image is produced.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
