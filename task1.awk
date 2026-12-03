# Each source line is split into pairs of output lines (up to two words each).
{
    sub(/\r$/, "")
    if (NF == 0) {
        print ""
        print "="
        next
    }
    lines = 0
    for (i = 1; i <= NF; i += 2) {
        print $i (i < NF ? " " $(i + 1) : "")
        lines++
    }
    if (lines % 2 == 1) print "="
}
