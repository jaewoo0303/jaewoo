while (<>) {
    chomp;
    next if $_ eq "";

    @field = split;

    if ($. == 1) {
        @subject = @field;

        printf "%-6s %-6s", $field[0], $field[1];

        for ($i = 2; $i <= $#field; $i++) {
            printf "%5s", $field[$i];
        }

        printf "%8s %8s\n", "총점", "평균";
        next;
    }

    $total = 0;

    printf "%-6s %-6s", $field[0], $field[1];

    for ($i = 2; $i <= $#field; $i++) {
        $total += $field[$i];
        $sum[$i] += $field[$i];
        printf "%5d", $field[$i];
    }

    $avg = $total / ($#field - 1);

    printf "%8d %8.1f\n", $total, $avg;

    $count++;
}

printf "%-13s", "과목평균";

for ($i = 2; $i <= $#subject; $i++) {
    printf "%5.1f", $sum[$i] / $count;
}

printf "\n";

