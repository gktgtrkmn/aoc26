#!/usr/bin/env perl
use v5.42;
use List::Util      qw(product);
use List::MoreUtils qw(frequency);
use Data::Printer;

my $file = shift // 'input';
open my $fh, '<', $file or die "$file: $!";
chomp( my @lines = <$fh> );

sub solve ( $cmp, @lines ) {
    my %count = frequency @lines;
    my @need =
      ( sort { $cmp->( $count{$a}, $count{$b} ) } keys %count )[ 0 .. 2 ];
    return product @need;
}

sub part1 (@lines) {
    return solve( sub ( $x, $y ) { $y <=> $x }, @lines );
}

sub part2 (@lines) {
    return solve( sub ( $x, $y ) { $x <=> $y }, @lines );
}

say 'Part 1: ', part1(@lines);
say 'Part 2: ', part2(@lines);
