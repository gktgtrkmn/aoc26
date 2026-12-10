#!/usr/bin/env perl
use v5.42;
use List::Util qw(first sum0);

my $file = shift // 'input';
open my $fh, '<', $file or die "$file: $!";
chomp( my @lines = <$fh> );

sub period ($s) {
    first { my $k = $_ - 1; $s !~ /([^?])(?:.{$_})*.{$k}(?!\1)[^?]/ }
      1 .. length($s);
}

say 'Part 1: ', sum0 map { period($_) } @lines;
say 'Part 2: ', period( join( '', @lines ) );
