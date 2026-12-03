#!/usr/bin/env perl
use v5.42;
use List::Util      qw(sum0 max min reduce first any all);
use List::MoreUtils qw(pairwise natatime);
use Data::Printer;

my $file = shift // 'input';
open my $fh, '<', $file or die "$file: $!";
chomp( my @lines = <$fh> );

sub part1 (@lines) {
    my $count = 0;
    for my $r ( 0 .. $#lines ) {
        my $max = $#lines - $r;
        $lines[$r] =~ /
            \#.*?\#
            (?(?{ pos() - 1 - $-[0] > $max }) (*PRUNE)(*FAIL) )
            (?{
                my ($i, $j) = ($-[0], pos() - 1);
                my $below = $lines[$r + $j - $i];
                $count++ if substr($below, $i, 1) eq '#'
                         && substr($below, $j, 1) eq '#';
            })
            (*FAIL)
        /x;
    }
    return $count;
}

sub part2 (@lines) { 0 }

say 'Part 1: ', part1(@lines);
say 'Part 2: ', part2(@lines);
