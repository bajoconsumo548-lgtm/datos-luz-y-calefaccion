#!/usr/bin/env bash
# Actualiza los conjuntos de datos. Si una fuente falla, ese archivo se queda como estaba.
set -uo pipefail
cd "$(dirname "$0")/.."
export TZ=Europe/Madrid
t=$(mktemp)

if curl -fsSL --max-time 60 https://cheaptorun.co.uk/europe-heating-cost-map/heating-cost-europe.csv -o "$t" && [ "$(wc -l < "$t")" -ge 250 ]; then
  cp "$t" data/coste-calefaccion-europa-regiones.csv; else echo "Europa: sin cambios"; fi

if curl -fsSL --max-time 60 https://bajoconsumo.es/coste-calefaccion-por-provincia/ | perl scripts/provincias.pl > "$t"; then
  cp "$t" data/coste-calefaccion-espana-provincias.csv; else echo "Provincias: sin cambios"; fi

# Desde el 2 de enero de 2027, cuando se publica la página; si aún no está, no hace nada.
if curl -fsSL --max-time 60 https://cheaptorun.co.uk/dehumidifier-running-costs/ | perl scripts/deshumidificadores.pl > "$t"; then
  cp "$t" data/deshumidificadores-consumo-reino-unido.csv; perl scripts/leeme-deshumidificadores.pl; else echo "Deshumidificadores: sin cambios"; fi

ini=$(date -d '10 days ago' +%F); fin=$(date +%F)
u="https://apidatos.ree.es/es/datos/mercados/precios-mercados-tiempo-real?start_date=${ini}T00:00&end_date=${fin}T23:59&time_trunc=hour"
if curl -fsSL --max-time 60 "$u" -o "$t"; then perl scripts/pvpc.pl data/precio-luz-pvpc-diario.csv < "$t" || echo "Luz: sin cambios"; else echo "Luz: sin cambios"; fi
rm -f "$t"
