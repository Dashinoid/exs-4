# query2: customer id:name:address:...; query4: order seller customer date total
FNR == NR {
    split($0, customer, ":")
    name = customer[2]
    sub(/^[[:space:]]+/, "", name)
    sub(/[[:space:]]+$/, "", name)
    names[customer[1]] = name
    next
}
$4 ~ /^[0-9][0-9]-[A-Z][A-Z][A-Z]-90$/ {
    totals[$3] += $5
}
END {
    for (id in totals) printf "%s\t%s\t%.2f\n", id, names[id], totals[id]
}
