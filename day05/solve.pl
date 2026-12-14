#!/usr/bin/env perl
use v5.42;
use List::Util qw(sum0);

my $file = shift // 'input';
open my $fh, '<', $file or die "$file: $!";
chomp( my @lines = <$fh> );

my @rules = (
    [
        qr/^\*(\d+)$/,
        sub ($n) {
            sub ($cur) { $cur * $n }
        }
    ],
    [
        qr{^/(\d+)$},
        sub ($n) {
            sub ($cur) { int( $cur / $n ) }
        }
    ],
    [
        qr/^(\d+)->(\d+)$/,
        sub ( $f, $t ) {
            sub ($cur) { $cur =~ s/\Q$f\E/$t/gr }
        }
    ],
    [
        qr/^(\d+)$/,
        sub ($d) {
            sub ($cur) { $cur == 0 ? $d : $cur . $d }
        }
    ],
    [
        qr/^bksp$/,
        sub () {
            sub ($cur) { chop $cur; $cur eq '' ? 0 : $cur }
        }
    ],
    [
        qr/^oct$/,
        sub () {
            sub ($cur) { sprintf '%o', $cur }
        }
    ],
);

sub parse_button($tok) {
    for my $rule (@rules) {
        my ( $re, $make ) = @$rule;
        return $make->( @{^CAPTURE} ) if $tok =~ $re;
    }
    die "unknown button: [$tok]\n";
}

my @buttons = map { parse_button($_) } $lines[0] =~ /\[([^\]]+)\]/g;

sub collect( $cur, $depth, $seen, @buttons ) {
    if ( $depth == 0 ) { $seen->{$cur} = 1; return }
    collect( $_->($cur), $depth - 1, $seen, @buttons ) for @buttons;
}

my %seen;
collect( 0, 3, \%seen, @buttons );
say sum0 keys %seen;
