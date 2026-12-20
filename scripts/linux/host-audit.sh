#!/usr/bin/env bash
set -euo pipefail
printf '%s\n' 'AmberOS Linux host audit (read-only)'
uname -a
printf '\nRAM:\n'
free -h
printf '\nFilesystem:\n'
df -h .
printf '\nCPU:\n'
nproc
