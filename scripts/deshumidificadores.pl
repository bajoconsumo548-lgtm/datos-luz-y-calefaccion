# Saca las tablas de cheaptorun.co.uk/dehumidifier-running-costs/ (stdin) como CSV (stdout): potencias oficiales y cálculos, sin precios de venta.
use strict; use warnings; local $/; my $h = <STDIN> // '';
my ($luz) = $h =~ /id="mo-t"[^>]*value="([\d.]+)"/ or die "sin tarifa\n"; my @r;
sub q1 { my $x = shift; $x =~ s/&amp;/&/g; $x =~ s/&#39;|&#x27;|&rsquo;/'/g; $x =~ s/"/""/g; "\"$x\"" }
for my $t (qw(compressor desiccant mini)) {
  my ($s) = $h =~ /<h2 id="$t">.*?<tbody>(.*?)<\/tbody>/s or next;
  while ($s =~ /<tr data-w="(\d+)"><td><b>([^<]+)<\/b>(.*?)<\/td><td class="o">([\d.]+) L<\/td>/gs) {
    my ($w, $n, $m, $l) = ($1, $2, $3, $4);
    my ($c) = $m =~ /^ <span class="muted small">([^<]+)</; my ($min) = $m =~ /Low setting ([\d,]+) W/; my ($sala) = $m =~ /room, ~([\d,]+) W/;
    push @r, join ',', $t, q1($n), q1($c // ''), $l, $w, $min // '', $sala // '', sprintf('%.3f', $w * 24 / 1000 / $l), sprintf('%.1f', $w / 1000 * $luz), sprintf('%.1f', $w * 24 / 1000 / $l * $luz), $luz;
  }
}
die "pocas filas\n" if @r < 30;
print "type,model,code,litres_per_day,watts,watts_low_setting,watts_in_20c_room,kwh_per_litre,pence_per_hour,pence_per_litre,electricity_pence_per_kwh\n", map { "$_\n" } @r;
