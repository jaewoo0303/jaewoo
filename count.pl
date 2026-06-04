while (<>) {
    chomp;
    next if $_ eq "";
    $count{$_}++;
}

foreach $word (sort keys %count) {
    print $word, " ", $count{$word}, "\n";
}

