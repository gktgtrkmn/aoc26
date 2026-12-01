#!/usr/bin/env perl
use v5.42;
use List::Util qw(sum0 max min reduce first any all);
use List::MoreUtils qw(pairwise natatime);
use Data::Printer;

my $file = shift // 'input';
open my $fh, '<', $file or die "$file: $!";
chomp(my @lines = <$fh>);

sub part1 (@lines) { 0 }

sub part2 (@lines) { 0 }

say 'Part 1: ', part1(@lines);
say 'Part 2: ', part2(@lines);
