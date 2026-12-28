# Saca la tabla «Todas las provincias» de la página (stdin) como CSV (stdout).
use strict; use warnings; local $/; my $h = <STDIN>;
$h =~ s/^.*?Todas las provincias//s or die "sin tabla\n"; my %v;
my @r; while ($h =~ /<tr><td class="num">(\d+)<\/td><td>([^<]+)<\/td><td class="num"><b>([\d.]+)[^<]*<\/b><\/td><td class="num">([\d.]+)[^<]*<\/td><td class="num">([^<]*?)\s*%<\/td>/g) {
  my ($n, $p, $a, $e, $v) = ($1, $2, $3, $4, $5); $a =~ s/\.//g; $e =~ s/\.//g; $v =~ s/\x{2212}|−/-/g; $v =~ s/\+//; $v =~ s/,/./; $v =~ s/[^\d.-]//g; next if $v{$n}++; push @r, "$n,\"$p\",$a,$e,$v" }
die "pocas filas\n" if @r < 50;
@r = sort { ($a =~ /^(\d+)/)[0] <=> ($b =~ /^(\d+)/)[0] } @r;
print "puesto,provincia,coste_octubre_abril_eur,coste_enero_eur,invierno_pasado_frente_a_media_10_anos_pct\n", map { "$_\n" } @r;
