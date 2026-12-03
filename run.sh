#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
export LC_ALL=C
awk -f task1.awk text.txt > result.txt
awk -f task2.awk query2 query4 | sort -t $'\t' -k3,3nr -k1,1n | sed -n '1,5p' > task2_result.txt
case "$(uname -s)" in
    Linux*) bash task3.sh / > task3_result.txt ;;
    *) printf '%s\n' 'Task 3 needs Linux/POSIX permissions. Run bash task3.sh / on the target Linux system.' >&2 ;;
esac
