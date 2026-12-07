# Análisis de especialización crediticia provincial en Argentina

## Descripción del proyecto

Proyecto de análisis de datos desarrollado con SQL en Google BigQuery, utilizando información pública del Banco Central de la República Argentina (BCRA) sobre préstamos por actividad económica y provincia.

El objetivo es analizar cómo se distribuye el crédito entre distintas actividades económicas en las provincias argentinas e identificar diferencias en la composición relativa del financiamiento respecto de la estructura nacional.

## Pregunta de análisis

¿Qué actividades económicas tienen una participación relativamente mayor en la cartera de préstamos de cada provincia, en comparación con la distribución nacional?

## Fuente de datos

- **Fuente:** Banco Central de la República Argentina (BCRA).
- **Dataset:** Préstamos por actividad y provincia.
- **Período analizado:** 30 de septiembre de 2026.
- **Cobertura:** 23 provincias y Ciudad Autónoma de Buenos Aires.
- **Herramienta:** Google BigQuery.

## Metodología

El análisis se desarrolló mediante las siguientes etapas:

1. Exploración de la estructura de los datos y sus niveles de actividad.
2. Identificación del período más reciente disponible.
3. Selección de seis sectores económicos para mantener una comparación homogénea.
4. Cálculo de la participación de cada sector sobre el crédito total de los seis sectores seleccionados en cada provincia.
5. Cálculo de la participación de cada actividad sobre el crédito nacional de esos mismos seis sectores.
6. Construcción del índice de especialización mediante la relación entre ambas participaciones.
7. Elaboración de rankings provinciales para cada actividad económica.

### Sectores económicos seleccionados

- Producción primaria.
- Industria manufacturera.
- Electricidad, gas y agua.
- Construcción.
- Comercio al por mayor y al por menor.
- Servicios.

## Indicador de especialización

El índice compara la participación de una actividad en el crédito de una provincia con la participación de esa misma actividad en el total nacional.

**Fórmula:**

Índice de especialización = Participación provincial / Participación nacional.

- **Índice mayor que 1:** la actividad tiene una participación relativa superior en la provincia respecto del total nacional.
- **Índice igual a 1:** ambas participaciones coinciden.
- **Índice menor que 1:** la actividad tiene una participación relativa inferior a la nacional.

El indicador mide la composición relativa del crédito dentro de los seis sectores seleccionados, no el volumen absoluto de préstamos ni la demanda insatisfecha.

## Herramientas utilizadas

- SQL.
- Google BigQuery.
- GitHub.

## Archivos del repositorio

- `01_exploracion.sql`: exploración inicial de los datos.
- `02_inspeccion_periodo.sql`: inspección de los registros del período más reciente.
- `03_indice_especializacion.sql`: cálculo del índice de especialización y ranking provincial.
- `resultado_03_especializacion.csv`: resultados de la consulta principal.

## Alcance y limitaciones

El análisis se basa en datos públicos del BCRA, correspondientes al último período disponible en la base utilizada.

La comparación se realiza sobre seis sectores económicos seleccionados, utilizando criterios homogéneos para las jurisdicciones analizadas.

El índice permite identificar diferencias en la composición relativa del crédito entre provincias, pero por sí solo no permite concluir sobre rentabilidad, riesgo crediticio, demanda potencial ni oportunidades comerciales.

## Principales resultados

El análisis identificó diferencias en la composición relativa del crédito bancario entre las provincias argentinas.

Para sintetizar los resultados, se seleccionaron tres casos destacados:

- **Catamarca – Construcción:** índice de especialización de 5,33. El sector representa el 19,03% del crédito seleccionado provincial, frente al 3,57% nacional.
- **Santa Cruz – Servicios:** índice de especialización de 2,34, indicando una participación relativa superior a la nacional.
- **Salta – Producción primaria:** índice de especialización de 1,87, también con una participación relativa superior a la nacional.

Estos tres casos ilustran diferencias de especialización entre provincias. El análisis completo contempla los seis sectores económicos y sus respectivos rankings provinciales.

## Conclusión

El índice de especialización constituye una herramienta exploratoria para analizar la distribución territorial y sectorial del crédito bancario.

Permite identificar actividades con mayor peso relativo en determinadas provincias, sin que el tamaño económico de cada jurisdicción domine la comparación.

Una especialización relativa elevada no implica necesariamente mayor volumen de crédito, demanda insatisfecha ni menor riesgo crediticio.

## Autor

Jose Leon Exequiel Gomez Paye.
