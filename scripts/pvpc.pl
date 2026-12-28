# Lee la respuesta de apidatos.ree.es (stdin) y fusiona los días completos en el CSV dado.
use strict; use warnings; use JSON::PP;
my $csv = shift; local $/; my $j = decode_json(<STDIN>);
my (%d, %h);
if (open my $f, '<', $csv) { my $l = <$f>; for (split /\n/, $l) { next if /^fecha/ || !/\S/; my @c = split /,/; $d{$c[0]} = $_ } }
for my $s (@{ $j->{included} || [] }) { next unless $s->{type} eq 'PVPC';
  for my $v (@{ $s->{attributes}{values} }) { push @{ $h{ substr($v->{datetime}, 0, 10) } }, $v->{value} } }
for my $f (keys %h) { my @v = @{ $h{$f} }; next if @v < 23;
  my ($s, $mn, $mx) = (0, $v[0], $v[0]); for (@v) { $s += $_; $mn = $_ if $_ < $mn; $mx = $_ if $_ > $mx }
  $d{$f} = sprintf('%s,%.2f,%.2f,%.2f', $f, $s / @v, $mn, $mx) }
die "pocos dias\n" if keys(%d) < 300;
open my $o, '>', $csv or die; print $o "fecha,precio_medio_eur_mwh,precio_minimo_eur_mwh,precio_maximo_eur_mwh\n"; print $o "$d{$_}\n" for sort keys %d;
