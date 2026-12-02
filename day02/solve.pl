#!/usr/bin/env perl
use v5.42;
use List::Util qw(reduce sum0);

my $file = shift // 'input';
open my $fh, '<', $file or die "$file: $!";
chomp( my @lines = <$fh> );
my $in = $lines[0];

my %val = (
    'r' => 0,
    'o' => 1,
    'y' => 2,
    'g' => 3,
    'b' => 4,
    'v' => 5,
);

sub dist ( $from, $to, $n = 6 ) {
    ( $to - $from - 1 ) % $n + 1;
}

sub part1 () {
    my $move = 0;
    my $cur  = $val{'r'};
    for my $c ( split //, $in ) {
        next unless exists $val{$c};
        my $inp = $val{$c};
        $move += dist( $cur, $inp );
        $cur = $inp;
    }
    $move;
}

sub part1_reduce() {
    my $r = reduce { [ $b, $a->[1] + dist( $a->[0], $b ) ] } [ 0, 0 ],
      map { $val{$_} // () } split //, $in;
    $r->[1];
}

my @orders = map {
    my $c = $_;
    [ sort { dist( $c, $b ) <=> dist( $c, $a ) } 0 .. 5 ]
} 0 .. 5;

sub part2 () {
    my @cnt = (0) x 6;
    $cnt[ $val{$_} ]++ for grep { exists $val{$_} } split //, $in;

    my ( $cur, $move ) = ( 0, 0 );
    for ( 1 .. sum0 @cnt ) {
        my ($to) = grep { $cnt[$_] } @{ $orders[$cur] };
        $cnt[$to]--;
        $move += dist( $cur, $to );
        $cur = $to;
    }
    $move;
}

say 'Part 1: ',             part1();
say 'Part 1 with reduce: ', part1_reduce();
say 'Part 2: ',             part2();
