# Bootloader / recovery status

Huawei ended its official bootloader unlock-code service in 2018. The handset's current unlock state is unknown. Do not pay unknown services or try random MTK preloader / SP Flash Tool packages as a first step.

The public `dura` TWRP tree documents recovery functionality and partition names, but its existence does not prove that the current phone can safely boot that recovery. It also does not prove that partition layout assumptions match build `1.0.0.156(C10)`.

Before any write operation, require:
- exact device properties and build fingerprint;
- read-only partition inventory and sizes;
- bootloader state and a documented supported unlock method;
- exact stock firmware package for DRA-LX5 C10;
- backups of relevant partitions and a verified restore path;
- verified recovery image and hashes for every image/archive.

This repository intentionally contains no flash command and no partition-writing script. Do not erase, format, unlock, or flash anything during the audit stage.
