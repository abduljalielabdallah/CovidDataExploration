SELECT Year, SUM(TotalRainfall_mm) AS TotalRain_mm
	FROM TotalRainFall..TotalRainFall
		GROUP BY Year
			ORDER BY Year;
-----------------------------------------------------------------------
SELECT Year, AVG(TotalRainfall_mm) AS AvgMonthlyRain_mm
	FROM TotalRainFall..TotalRainFall
		GROUP BY Year
			ORDER BY Year;
-----------------------------------------------------------------------
SELECT Year, Region, SUM(TotalRainfall_mm) AS Total_mm
	FROM TotalRainFall..TotalRainFall
		GROUP BY Year, Region
			ORDER BY Year, Total_mm DESC;
-----------------------------------------------------------------------
SELECT TOP 10 Region, SUM(TotalRainfall_mm) AS Total_mm
	FROM TotalRainFall..TotalRainFall
		WHERE Year = 2015
			GROUP BY Region
				ORDER BY Total_mm DESC;
-----------------------------------------------------------------------
SELECT
  Year,
  Region,
  SUM(TotalRainfall_mm) AS Total_mm,
  LAG(SUM(TotalRainfall_mm)) OVER (PARTITION BY Region ORDER BY Year) AS PrevYear_mm,
  CASE 
    WHEN LAG(SUM(TotalRainfall_mm)) OVER (PARTITION BY Region ORDER BY Year) = 0 THEN null
    ELSE (SUM(TotalRainfall_mm) - LAG(SUM(TotalRainfall_mm)) OVER (PARTITION BY Region ORDER BY Year)) 
         / LAG(SUM(TotalRainfall_mm)) OVER (PARTITION BY Region ORDER BY Year) * 100
  END AS YoY_pct
		FROM TotalRainFall..TotalRainFall
			GROUP BY Year, Region
				ORDER BY Region, Year;
-----------------------------------------------------------------------
