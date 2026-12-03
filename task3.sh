#!/usr/bin/env bash
set -euo pipefail
# Only direct children, only regular files/directories, rwx for all three classes.
# An optional directory permits a reproducible test without modifying /.
find "${1:-/}" -mindepth 1 -maxdepth 1 \( -type f -o -type d \) -perm -0777 -printf '.\n' | wc -l
