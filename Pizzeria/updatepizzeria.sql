
-- Esborra tots els al·lergògens que no estiguin en cap ingredient.


DELETE FROM AL_LERGOGENS
WHERE id NOT IN (
    SELECT DISTINCT id_alergogen
    FROM INGREDIENTS_AL_LERGOGENS
);


-- Incrementa en un 20% el preu dels ingredients que no s’hagin sol·licitat en cap pizza.

UPDATE INGREDIENTS
SET preu = preu * 1.20
WHERE id NOT IN (
    SELECT DISTINCT id_ingredient
    FROM PIZZES_INGREDIENTS
);

-- Esborra la/les comandes que tinguin el menor preu_total. (punt extra)

CREATE TEMPORARY TABLE temp_min_preu_total AS
SELECT MIN(preu_total) AS min_preu
FROM COMANDES;


DELETE FROM COMANDES
WHERE preu_total = (SELECT min_preu FROM temp_min_preu_total);


