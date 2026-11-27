SELECT
  period,
  activity_level,
  COUNT(*) AS cantidad_registros,
  COUNT(DISTINCT province) AS cantidad_provincias,
  SUM(amount_thousand_pesos) AS total_miles_pesos
FROM `portfolio-banca.portfolio_banca.prestamos_actividad_provincia_2026`
GROUP BY
  period,
  activity_level
ORDER BY
  period DESC,
  activity_level;
