# Precio de la luz y coste de la calefacción eléctrica: datos abiertos

Cuatro conjuntos de datos en CSV, revisados cada día, sobre lo que cuesta la electricidad en España y lo que cuesta calentar una habitación con un radiador eléctrico en cada provincia española y en 283 regiones de Europa.

Los mantiene el equipo de [BajoConsumo](https://bajoconsumo.es/), que los usa para sus mapas y calculadoras. Puedes usarlos libremente citando la fuente (ver «Licencia»).

*English summary below.*

## Archivos

| Archivo | Qué contiene | Filas |
|---|---|---|
| [`data/precio-luz-pvpc-diario.csv`](data/precio-luz-pvpc-diario.csv) | Precio medio, mínimo y máximo del PVPC cada día desde el 1 de enero de 2024, en €/MWh | una por día |
| [`data/coste-calefaccion-espana-provincias.csv`](data/coste-calefaccion-espana-provincias.csv) | Coste de calentar una habitación de octubre a abril y en enero, por provincia | 55 |
| [`data/coste-calefaccion-europa-regiones.csv`](data/coste-calefaccion-europa-regiones.csv) | Coste anual de calentar la misma habitación en cada región europea (NUTS 2), en euros y en libras | 283 |
| [`data/deshumidificadores-consumo-reino-unido.csv`](data/deshumidificadores-consumo-reino-unido.csv) | Potencia oficial, coste por hora y coste por litro de agua de los deshumidificadores que se venden en el Reino Unido | uno por modelo |

## Cómo se calcula

**Precio de la luz.** PVPC de la tarifa 2.0TD (término de energía con peajes y cargos, sin impuestos), de la API pública de Red Eléctrica de España ([apidatos.ree.es](https://apidatos.ree.es)). Cada fila es la media, el mínimo y el máximo de las 24 horas de ese día (hora peninsular). Solo se guardan días completos.

**Provincias de España.** Una habitación de 15 m², con un aislamiento normal, calentada 5 horas al día con un radiador eléctrico. El frío de cada provincia sale de los grados-día de calefacción de Eurostat (media de los inviernos 2015 a 2025) y el precio es el PVPC con impuestos, media de los últimos 30 días; por eso las cifras cambian un poco cada día. La última columna compara el invierno pasado con esa media. Explicación completa y mapa: [bajoconsumo.es/coste-calefaccion-por-provincia](https://bajoconsumo.es/coste-calefaccion-por-provincia/).

**Regiones de Europa.** La misma habitación y el mismo radiador en todas partes: grados-día de Eurostat por región NUTS 2 (media de 2016 a 2025) y precio de la electricidad doméstica de Eurostat (primer semestre de 2026); para Gran Bretaña, el tope de precios de Ofgem. Compara el mismo aparato eléctrico en todos los países: en muchos hogares nórdicos se usan bombas de calor o calefacción de distrito, que cuestan menos. Explicación completa y mapa: [cheaptorun.co.uk/europe-heating-cost-map](https://cheaptorun.co.uk/europe-heating-cost-map/).

**Deshumidificadores.** Potencia y litros al día que publica cada fabricante, por el tope de precios de Ofgem. «Por litro» es la potencia durante 24 horas entre los litros al día. No todos los fabricantes miden en las mismas condiciones y en casa se saca menos agua: sirve para comparar modelos del mismo tipo. Son cálculos, no mediciones nuestras. Buscador y explicación: [cheaptorun.co.uk/dehumidifier-running-costs](https://cheaptorun.co.uk/dehumidifier-running-costs/).

## Límites

Son estimaciones para comparar zonas, no la factura de una casa concreta: el aislamiento, las horas de uso y la tarifa de cada hogar cambian el resultado. Si ves un error, abre una incidencia en este repositorio.

## Licencia

Datos bajo [Creative Commons Atribución 4.0 (CC BY 4.0)](LICENSE). Puedes copiarlos, transformarlos y publicarlos, también con fines comerciales, citando la fuente con un enlace:

> Fuente: [BajoConsumo](https://bajoconsumo.es/) (datos de España) · [CheapToRun](https://cheaptorun.co.uk/) (datos de Europa)

Los datos de origen son de Red Eléctrica de España, Eurostat y Ofgem.

---

## English summary

Open data, updated daily, as CSV files:

- **Spanish regulated electricity price (PVPC)**, daily average, minimum and maximum since 1 January 2024, in €/MWh. Source: Red Eléctrica de España.
- **Cost of heating one room with an electric heater in each of Spain's 55 provinces**, October to April and in January.
- **Cost of heating the same room in 283 European regions (NUTS 2)**, in euros and pounds, from Eurostat heating degree days and household electricity prices, and the Ofgem price cap for Great Britain.
- **Dehumidifier running costs by model (UK)**: makers' published watts and litres a day, with cost per hour and per litre of water at the Ofgem price cap. Calculated from the makers' figures, not measured by us. Makers do not all test in the same conditions, so compare models of the same type. Searchable version: [cheaptorun.co.uk/dehumidifier-running-costs](https://cheaptorun.co.uk/dehumidifier-running-costs/).

Method: a 15 m² room heated 5 hours a day with the same electric heater everywhere. Full method and maps: [cheaptorun.co.uk/europe-heating-cost-map](https://cheaptorun.co.uk/europe-heating-cost-map/) and [bajoconsumo.es/coste-calefaccion-por-provincia](https://bajoconsumo.es/coste-calefaccion-por-provincia/).

Licence: CC BY 4.0. Please credit [CheapToRun](https://cheaptorun.co.uk/) or [BajoConsumo](https://bajoconsumo.es/) with a link.
