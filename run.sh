#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
export LC_ALL=C
sed -E -n -f task1.sed < text.txt > result.txt
bash task2.sh > task2_result.txt
case "$(uname -s)" in
    Linux*) bash task3.sh / > task3_result.txt ;;
    *) printf '%s\n' 'Task 3 needs Linux/POSIX permissions. Run bash task3.sh / on the target Linux system.' >&2 ;;
esac
