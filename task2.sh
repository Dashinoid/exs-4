#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
customers=${1:-query2}
orders=${2:-query4}

# sed selects customer id and total for 1990; sort groups customer ids.
# Bash adds integer cents to avoid rounding errors in decimal money.
totals() {
    local id amount whole fraction cents previous='' sum=0
    while IFS=$'\t' read -r id amount; do
        if [[ -n "$previous" && "$id" != "$previous" ]]; then
            printf '%s\t%d.%02d\n' "$previous" "$((sum / 100))" "$((sum % 100))"
            sum=0
        fi
        whole=${amount%%.*}
        fraction=00
        if [[ "$amount" == *.* ]]; then fraction=${amount#*.}; fi
        fraction=${fraction}00
        fraction=${fraction:0:2}
        cents=$((10#$whole * 100 + 10#$fraction))
        sum=$((sum + cents))
        previous=$id
    done
    if [[ -n "$previous" ]]; then
        printf '%s\t%d.%02d\n' "$previous" "$((sum / 100))" "$((sum % 100))"
    fi
}

join -t $'\t' -1 1 -2 1 -o 1.1,1.2,2.2 \
    <(cut -d ':' -f 1,2 "$customers" | sed -E 's/[[:space:]]+$//; s/:/\t/; s/\t[[:space:]]+/\t/' | sort -t $'\t' -k1,1) \
    <(sed -E -n 's/\r$//; s/^[[:space:]]*[0-9]+[[:space:]]+[^[:space:]]+[[:space:]]+([0-9]+)[[:space:]]+[0-9]{2}-[A-Z]{3}-90[[:space:]]+([0-9]+(\.[0-9]{1,2})?)[[:space:]]*$/\1\t\2/p' "$orders" | sort -t $'\t' -k1,1 | totals) \
    | sort -t $'\t' -k3,3nr -k1,1n | sed -n '1,5p'
