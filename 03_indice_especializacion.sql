WITH base AS (
  SELECT
    period,
    province,
    activity_name_es,
    amount_thousand_pesos
  FROM
    `portfolio-banca.portfolio_banca.prestamos_actividad_provincia_2026`
  WHERE
    period = (
      SELECT MAX(period)
      FROM `portfolio-banca.portfolio_banca.prestamos_actividad_provincia_2026`
    )
    AND activity_level = 0
    AND activity_name_es IN (
      'Producción primaria',
      'Industria manufacturera',
      'Electricidad, gas y agua',
      'Construcción',
      'Comercio al por mayor y al por menor: reparación de vehículos automotores, motocicletas, efectos personales y enseres domésticos',
      'Servicios'
    )
),

provincia_total AS (
  SELECT
    province,
    SUM(amount_thousand_pesos) AS total_provincia
  FROM base
  GROUP BY province
),

actividad_nacional AS (
  SELECT
    activity_name_es,
    SUM(amount_thousand_pesos) AS total_actividad_nacional
  FROM base
  GROUP BY activity_name_es
),

total_nacional AS (
  SELECT
    SUM(amount_thousand_pesos) AS total_nacional
  FROM base
),

indicadores AS (
  SELECT
    b.period,
    b.province,
    b.activity_name_es AS actividad,
    b.amount_thousand_pesos AS credito_miles_pesos,

    SAFE_DIVIDE(
      b.amount_thousand_pesos,
      p.total_provincia
    ) * 100 AS participacion_provincial_pct,

    SAFE_DIVIDE(
      a.total_actividad_nacional,
      n.total_nacional
    ) * 100 AS participacion_nacional_pct,

    SAFE_DIVIDE(
      SAFE_DIVIDE(
        b.amount_thousand_pesos,
        p.total_provincia
      ),
      SAFE_DIVIDE(
        a.total_actividad_nacional,
        n.total_nacional
      )
    ) AS indice_especializacion

  FROM base b
  JOIN provincia_total p
    USING (province)
  JOIN actividad_nacional a
    USING (activity_name_es)
  CROSS JOIN total_nacional n
)

SELECT
  period,
  province,
  actividad,
  ROUND(credito_miles_pesos, 2) AS credito_miles_pesos,
  ROUND(participacion_provincial_pct, 2) AS participacion_provincial_pct,
  ROUND(participacion_nacional_pct, 2) AS participacion_nacional_pct,
  ROUND(indice_especializacion, 3) AS indice_especializacion,

  RANK() OVER (
    PARTITION BY actividad
    ORDER BY indice_especializacion DESC
  ) AS ranking_especializacion

FROM indicadores
ORDER BY
  actividad,
  ranking_especializacion;