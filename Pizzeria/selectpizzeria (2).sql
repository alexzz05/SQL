
-- Llista el nom, adreça i telèfon de tots els clients.

SELECT nom, adreça, telefon
FROM CLIENTS;



-- Llista totes les pizzes que tenen un preu base superior a 10 euros.

SELECT nom, preu_base
FROM PIZZES
WHERE preu_base > 10;



-- Mostra la pizza amb el preu base més car.

SELECT nom, preu_base
FROM PIZZES
WHERE preu_base = (SELECT MAX(preu_base) FROM PIZZES);



-- Llista les 3 masses més cares ordenades per preu, de la més cara a la més barata.

SELECT nom, preu
FROM MASSES
ORDER BY preu DESC
LIMIT 3;



-- Llista quantes comandes ha fet cada client.

SELECT CLIENTS.nom, COUNT(COMANDES.num_comanda) AS total_comandes
FROM CLIENTS
LEFT JOIN COMANDES ON CLIENTS.dni = COMANDES.dni_client
GROUP BY CLIENTS.nom;



-- Llista totes les comandes realitzades abans del migdia.

SELECT * 
FROM COMANDES
WHERE TIME(data) < '12:00:00';



-- Llista els ingredients que contenen al·lergògens, mostrant només el nom de l'ingredient amb l’àlias “Ingredients amb al·lergògens”.

SELECT nom AS Ingredients amb al·legogens 
FROM INGREDIENTS
WHERE id IN(SELECT id_ingredient FROM INGREDIENTS_AL_LERGOGENS)


-- Mostra la mitjana de preu per ingredient.

SELECT AVG(preu) AS mitjana_preu_ingredient
FROM INGREDIENTS;



-- Mostra el total de grams d’ingredients que conté cada pizza.

SELECT PIZZES.nom AS pizza, SUM(PIZZES_INGREDIENTS.grams_per_ingredient) AS total_grams
FROM PIZZES
INNER JOIN PIZZES_INGREDIENTS ON PIZZES.id = PIZZES_INGREDIENTS.id_pizza
GROUP BY PIZZES.nom;



-- Llista el nombre total de comandes per client, mostrant el nom del client i el total de comandes realitzades.  (punt extra)

SELECT CLIENTS.nom AS client, COUNT(COMANDES.num_comanda) AS total_comandes
FROM CLIENTS
INNER JOIN COMANDES ON CLIENTS.dni = COMANDES.dni_client
GROUP BY CLIENTS.nom;




-- Llista les pizzes que tenen més de tres ingredients, mostrant el nom de la pizza i el número d'ingredients.  (punt extra)

SELECT PIZZES.nom AS pizza, COUNT(PIZZES_INGREDIENTS.id_ingredient) AS num_ingredients
FROM PIZZES
INNER JOIN PIZZES_INGREDIENTS ON PIZZES.id = PIZZES_INGREDIENTS.id_pizza
GROUP BY PIZZES.nom
HAVING COUNT(PIZZES_INGREDIENTS.id_ingredient) > 3;



/*
	Extreu la facturació que ha tingut un client específic en tota la seva vida, indicant la base imposable, 
	l'IVA i el total facturat. Notes: Si entenem el preu total d’una comanda, com a preu que inclou IVA, 
	la base imposable la podem calcular extraient l’IVA, és a dir, Base imposable = SUM(preu_total / 1,21) [preu 100%].
	Si l’IVA l’entenem com l’impost de valor afegit de 21%, aquest el podem calcular com IVA = SUM(preu_total - (preu_total / 1,21)) [preu 21%].
	D’aquesta manera, el total facturat és el cost guardat a la base de dades, és a dir, Total facturat = SUM(preu_total) [preu 121%].
	Pista: Per obtenir aquests valors, es necessita utilitzar la funció GROUP BY per a agrupar els resultats de cada suma per client.

*/

SELECT CLIENTS.nom AS client,
       SUM(COMANDES.preu_total / 1.21) AS base_imposable,
       SUM(COMANDES.preu_total - (COMANDES.preu_total / 1.21)) AS iva,
       SUM(COMANDES.preu_total) AS total_facturat
FROM COMANDES
JOIN CLIENTS ON COMANDES.dni_client = CLIENTS.dni
WHERE CLIENTS.dni = '12345678A'
