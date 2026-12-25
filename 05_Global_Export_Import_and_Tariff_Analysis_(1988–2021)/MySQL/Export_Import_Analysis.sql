USE trade_db;

SELECT * FROM trade;

SELECT COUNT(*) FROM trade;

SELECT * FROM trade LIMIT 5;


--  Top 10 partner countries in 2021
SELECT `Partner Name`, ROUND(Export_Bn, 0) AS export_bn
FROM trade
WHERE type = 'Country' AND year = 2021
ORDER BY export_bn DESC
LIMIT 10;

-- Top 10 Partner Countries by Total Export (1988-2021)
SELECT `Partner Name`, ROUND(SUM(Export_Bn), 0) AS total_export
FROM trade
WHERE type = 'Country'
GROUP BY `Partner Name`
ORDER BY total_export DESC
LIMIT 10;

--  Years When World Exports Fell
WITH yearly AS (
    SELECT Year, Export_Bn,
           LAG(Export_Bn) OVER (ORDER BY Year) AS previous_bn
    FROM trade
    WHERE type = 'World'
)
SELECT Year,
       ROUND((Export_Bn - previous_bn) * 100 / previous_bn, 1) AS growth_pct
FROM yearly
WHERE Export_Bn < previous_bn
ORDER BY growth_pct;

-- Number 1 partner country of each year
WITH ranked AS (
    SELECT Year, `Partner Name`, Export_Bn,
           RANK() OVER (PARTITION BY Year ORDER BY Export_Bn DESC) AS rnk
    FROM trade
    WHERE type = 'Country'
)
SELECT Year, `Partner Name`, ROUND(Export_Bn, 0) AS export_bn
FROM ranked
WHERE rnk = 1
ORDER BY Year;

--  Country share in world export, 2021
SELECT `Partner Name`,
       ROUND(Export_Bn, 0) AS export_bn,
       ROUND(Export_Bn * 100 / (
             SELECT Export_bn FROM trade
             WHERE Type = 'World' AND Year = 2021
       ), 1) AS share_pct
FROM trade
WHERE Type = 'Country' AND Year = 2021
ORDER BY share_pct DESC
LIMIT 10;

-- Countries with total export above 10,000 billion
SELECT `Partner Name`, ROUND(SUM(export_bn), 0) AS total_export
FROM trade
WHERE Type = 'Country'
GROUP BY `Partner Name`
HAVING SUM(Export_Bn) > 10000
ORDER BY total_export DESC;

--  Biggest export-import gap, 2021
SELECT `Partner Name`,
       ROUND(Export_Bn - Import_Bn, 0) AS gap_bn,
       CASE
           WHEN Export_Bn > Import_Bn THEN 'Export higher'
           ELSE 'Import higher'
       END AS result
FROM trade
WHERE Type = 'Country' AND Year = 2021
ORDER BY ABS(Export_Bn - Import_Bn) DESC
LIMIT 5;