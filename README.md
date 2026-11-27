# Análisis de especialización crediticia provincial en Argentina

## Descripción del proyecto

Proyecto de análisis de datos realizado con SQL en BigQuery, utilizando información pública del Banco Central de la República Argentina (BCRA) sobre préstamos por actividad económica y provincia.

El objetivo es explorar cómo se distribuye el crédito entre distintas actividades económicas en las provincias argentinas y detectar diferencias en la composición relativa del financiamiento.

## Pregunta de análisis

¿Qué actividades económicas tienen una participación relativamente mayor en la cartera de préstamos de cada provincia, en comparación con la distribución nacional?

## Fuente de datos

- **Fuente:** Banco Central de la República Argentina (BCRA)
- **Dataset:** Préstamos por actividad y provincia
- **Período analizado:** 2026-09-30 (30 de septiembre de 2026)
- **Herramienta:** Google BigQuery

## Metodología

1. Exploración de la estructura de los datos y sus niveles de actividad.
2. Selección del período más reciente disponible.
3. Filtrado de seis grandes sectores económicos para mantener una comparación homogénea.
4. Cálculo de la participación de cada sector dentro del crédito provincial.
5. Comparación con la participación del mismo sector en el total nacional.
6. Cálculo de un índice de especialización y ranking por actividad.

## Indicador de especialización

El índice compara la participación de una actividad en el crédito de una provincia con la participación de esa misma actividad en el total nacional.

- **Índice mayor que 1:** la actividad tiene una participación relativamente superior en la provincia.
- **Índice igual a 1:** la participación provincial coincide con la nacional.
- **Índice menor que 1:** la participación provincial es inferior a la nacional.

El indicador mide composición relativa del crédito, no el volumen absoluto de préstamos ni la demanda insatisfecha.

## Herramientas utilizadas

- SQL
- Google BigQuery
- GitHub

## Archivos del repositorio

- `01_exploracion.sql`: exploración inicial de los datos.
- `02_inspeccion_periodo.sql`: inspección de los registros del período más reciente.
- `03_indice_especializacion.sql`: cálculo del índice de especialización y ranking provincial.
- `resultado_03_especializacion.csv.`: resultado de la consulta principal.

## Alcance y limitaciones

El análisis se basa en los sectores seleccionados y en el período disponible en la base utilizada. El índice permite comparar la composición relativa del crédito entre provincias, pero por sí solo no permite concluir sobre rentabilidad, riesgo crediticio, demanda potencial ni oportunidades comerciales.

## Principales resultados y conclusión

El análisis identificó diferencias en la composición relativa del crédito bancario entre las provincias argentinas.

Entre los resultados destacados:

- **Catamarca – Construcción:** índice de especialización de **5,33**. El sector representa el **19,03%** del crédito seleccionado provincial, frente al **3,57%** nacional.
- **Santa Cruz – Servicios:** índice de especialización de **2,34**, lo que indica que la participación relativa de los servicios en el crédito provincial es más del doble de la referencia nacional.
- **Salta – Producción primaria:** índice de especialización de **1,87**, con una participación relativa superior a la nacional.

Estos resultados muestran que determinadas actividades tienen un peso relativo mayor en algunas provincias que en la estructura nacional. El índice permite identificar estas diferencias sin que el tamaño económico de cada jurisdicción domine la comparación.

En conclusión, el análisis funciona como una herramienta exploratoria para describir la composición del financiamiento provincial. Una especialización relativa elevada no implica necesariamente mayor volumen de crédito, demanda insatisfecha ni menor riesgo crediticio.

## Autor

Jose Leon Exequiel Gomez Paye.
