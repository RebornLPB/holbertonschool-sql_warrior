SELECT
    c.code_client,
    c.prenom,
    c.nom,
    COUNT(f.num_facture) AS nombre_de_location,
    ROUND(SUM(m.prix_base * t.coefficient), 2) AS total_depenses
FROM clients c
INNER JOIN factures f ON c.code_client = f.code_client
INNER JOIN table_location l ON f.num_facture = l.num_facture
INNER JOIN mangas m ON l.num_manga = m.num_manga
INNER JOIN types_location t ON t.code_type = l.code_type
GROUP BY c.code_client, c.prenom, c.nom
ORDER BY total_depenses DESC
LIMIT 5;
