BEGIN {
    printf "%-6s %s %5s %5s %5s %6s %6s\n",
           "학번","이름","국어","영어","수학","총점","평균"
}

NR > 1 && NF > 0 {
    total = $3 + $4 + $5
    avg = total / 3

    kor += $3
    eng += $4
    math += $5
    count++

    printf "%-6s %s %5d %5d %5d %6d %6.1f\n",
           $1, $2, $3, $4, $5, total, avg
}

END {
    printf "\n과목평균 %5.1f %5.1f %5.1f\n",
           kor/count, eng/count, math/count
}

