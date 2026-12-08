SELECT
    c.ville,
    SUM(CASE WHEN g.signification = 'Aventure' THEN 1 ELSE 0  END) AS Aventure,
    SUM(CASE WHEN g.signification = 'Fantasy' THEN 1 ELSE 0  END) AS Fantasy,
    SUM(CASE WHEN g.signification = 'Horreur' THEN 1 ELSE 0  END) AS Horreur,
    SUM(CASE WHEN g.signification = 'Shōnen' THEN 1 ELSE 0  END) AS Shōnen
FROM clients c
INNER JOIN factures f ON c.code_client = f.code_client
INNER JOIN table_location t ON f.num_facture = t.num_facture
INNER JOIN mangas m ON t.num_manga = m.num_manga
INNER JOIN genres_manga g ON m.code_genre = g.code_genre
GROUP BY ville
ORDER BY ville ASC;
