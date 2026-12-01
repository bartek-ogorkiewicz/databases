WITH wsp (x, y) AS (
  SELECT DISTINCT a1.autor, a2.autor
  FROM Autorstwo a1
  JOIN Autorstwo a2 ON a1.praca = a2.praca AND a1.autor <> a2.autor
),
bfs (autor, d) AS (
  SELECT id, 0 FROM Autor WHERE id = 'Pilipczuk Mi'
  UNION ALL
  SELECT w.y, b.d + 1
  FROM bfs b
  JOIN wsp w ON w.x = b.autor
)
CYCLE autor SET cykl TO '1' DEFAULT '0'
SELECT a.id, MIN(b.d) AS liczba
FROM Autor a
LEFT JOIN bfs b ON b.autor = a.id AND b.cykl = '0'
GROUP BY a.id
ORDER BY a.id;
