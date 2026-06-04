NR == 1 {
    printf "%-6s %-6s", $1, $2

    for (i = 3; i <= NF; i++) {
        subject[i] = $i
        printf "%5s", $i
    }

    printf "%6s %6s\n", "총점", "평균"
    next
}

NF > 0 {
    total = 0

    printf "%-6s %-6s", $1, $2

    for (i = 3; i <= NF; i++) {
        total += $i
        sum[i] += $i
        printf "%5d", $i
    }

    avg = total / (NF - 2)

    printf "%6d %6.1f\n", total, avg
    count++
}

END {
    printf "%-13s", "과목평균"

    for (i = 3; i in subject; i++) {
        printf "%5.1f", sum[i] / count
    }

    printf "\n"
}

