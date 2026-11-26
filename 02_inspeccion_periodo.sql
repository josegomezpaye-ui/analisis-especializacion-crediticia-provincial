SELECT
  period,
  activity_level,
  activity_name_es,
  province,
  amount_thousand_pesos
FROM `portfolio-banca.portfolio_banca.prestamos_actividad_provincia_2026`
WHERE period = (
  SELECT MAX(period)
  FROM `portfolio-banca.portfolio_banca.prestamos_actividad_provincia_2026`
)
ORDER BY
  activity_level,
  activity_name_es,
  province
LIMIT 100;