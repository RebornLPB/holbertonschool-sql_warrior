SELECT
    m.titre,
    k.prenom,
    k.nom,
    k.pays
FROM mangas m
INNER JOIN mangakas k ON m.code_mangaka = k.code_mangaka
ORDER BY m.titre ASC;
