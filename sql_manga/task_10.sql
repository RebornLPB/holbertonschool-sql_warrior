SELECT
    f.num_facture,
    c.prenom,
    c.nom,
    m.titre,
    t.libelle,
    l.date_retour
FROM clients c
INNER JOIN factures f ON c.code_client = f.code_client
INNER JOIN table_location l ON f.num_facture = l.num_facture
INNER JOIN mangas m ON l.num_manga = m.num_manga
INNER JOIN types_location t ON l.code_type = t.code_type;
