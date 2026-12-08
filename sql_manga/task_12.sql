SELECT
    m.titre,
    k.prenom,
    k.nom,
    g.signification
FROM mangas m
INNER JOIN mangakas k ON m.code_mangaka = k.code_mangaka
INNER JOIN genres_manga g ON g.code_genre = m.code_genre
WHERE g.signification = 'Horreur'
ORDER BY m.titre ASC;
