-- Validation queries verifying Power Query (.pq) transformations and SQLite import integrity
-- Checks row counts, key 2025 metrics, per-capita ratios, and growth vs. 2019

-- Verify row counts against Power Query (.pq) source tables
SELECT COUNT(*) FROM Visitors;       
SELECT COUNT(*) FROM Museums;        
SELECT COUNT(*) FROM Population;     
SELECT COUNT(*) FROM Voivodeships;   

-- Inspect actual column definitions in Voivodeships
PRAGMA table_info(Voivodeships);    

-- Total national visitors in 2025 (Power BI benchmark: 46,242,767)
SELECT SUM(CAST(wartosc AS INTEGER)) AS visitors_2025
FROM Visitors
WHERE rok = '2025';

-- Total museums in 2025 (Power BI benchmark: 994)
SELECT SUM(CAST(wartosc AS INTEGER)) AS museums_2025
FROM Museums
WHERE rok = '2025';

-- Visitors per capita by voivodeship in 2025 (Małopolskie ~3.84 at the top)
SELECT v.Voivodeship,
       ROUND(1.0 * CAST(vis.wartosc AS INTEGER) / CAST(pop.wartosc AS INTEGER), 2) AS visitors_per_capita
FROM Visitors vis
JOIN Population pop
  ON pop.id_jednostki = vis.id_jednostki AND pop.rok = vis.rok
JOIN Voivodeships v
  ON v.id_jednostki = vis.id_jednostki
WHERE vis.rok = '2025'
ORDER BY visitors_per_capita DESC;
       
-- Visitor growth in 2025 vs. 2019 by voivodeship (Warmińsko-Mazurskie and Wielkopolskie about +35%)
SELECT v.Voivodeship,
       ROUND(100.0 * (CAST(a.wartosc AS INTEGER) * 1.0 / CAST(b.wartosc AS INTEGER) - 1), 1) AS pct_vs_2019
FROM Visitors a
JOIN Visitors b
  ON b.id_jednostki = a.id_jednostki AND b.rok = '2019'
JOIN Voivodeships v
  ON v.id_jednostki = a.id_jednostki
WHERE a.rok = '2025'
ORDER BY pct_vs_2019 DESC;

-- National visitors growth vs 2019 (expected about +14.98%)
SELECT ROUND(100.0 * (
         SUM(CASE WHEN rok = '2025' THEN CAST(wartosc AS INTEGER) END) * 1.0
       / SUM(CASE WHEN rok = '2019' THEN CAST(wartosc AS INTEGER) END) - 1), 2) AS pct_vs_2019
FROM Visitors;
