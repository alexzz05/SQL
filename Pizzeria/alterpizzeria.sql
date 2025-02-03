

-- Que les claus primàries numèriques siguin de tipus auto_increment.

ALTER TABLE COMANDES MODIFY num_comanda INT AUTO_INCREMENT;
ALTER TABLE PIZZES MODIFY id INT AUTO_INCREMENT;
ALTER TABLE MASSES MODIFY id INT AUTO_INCREMENT;
ALTER TABLE AL_LERGOGENS MODIFY id INT AUTO_INCREMENT;
ALTER TABLE TIPUS_INGREDIENTS MODIFY id INT AUTO_INCREMENT;
ALTER TABLE INGREDIENTS MODIFY id INT AUTO_INCREMENT;


-- Que el camp estat de la taula COMANDES, sigui una enumeració dels valors (‘en preparació’, ‘lliurada’, ‘cancel·lada’).

ALTER TABLE COMANDES 
MODIFY estat ENUM('en preparació', 'lliurada', 'cancel·lada') NOT NULL;


-- Que el camp grams_per_ingredient de la taula PIZZES_INGREDIENTS, només pugui tenir un valor entre 10 i 30.

ALTER TABLE PIZZES_INGREDIENTS
ADD CONSTRAINT chk_grams_per_ingredient
CHECK (grams_per_ingredient BETWEEN 10 AND 30);
