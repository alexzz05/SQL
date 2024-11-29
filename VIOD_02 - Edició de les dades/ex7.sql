

CREATE TABLE zoo(
	id_zoo INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nom_zoo VARCHAR(20) NOT NULL,
	ciutat_zoo VARCHAR(20),
	pais_zoo CHAR(15),
	pressupost_zoo UNSIGNED INT,
	grandaria_zoo INT UNSIGNED CHECK (grandaria_zoo > 1000 AND grandaria_zoo < 1000000)

);

CREATE TABLE especie(
	id_especie INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nom_vulgar VARCHAR(20),
	nom_cientific VARCHAR(30) NOT NULL UNIQUE,
	familia VARCHAR(20) NOT NULL,
	en_perill_extincio BOOLEAN
);

CREATE TABLE animal(
	id_animal INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	num_identificacio INT UNSIGNED NOT NULL UNIQUE,
	sexe ENUM('male','female'),
	any_naixement SMALLINT,
	pais_origen VARCHAR(20),
	continent VARCHAR(15),
	id_zoo INT NOT NULL,
	id_especie INT NOT NULL,
	FOREIGN KEY (id_zoo) REFERENCES zoo(id_zoo) ON UPDATE CASCADE ON DELETE CASCADE,
	FOREIGN KEY (id_especie) REFERENCES especie(id_especie) ON UPDATE CASCADE ON DELETE CASCADE
);


----------------------------------------------------------------------------------------------------------------------------------------------




/*

Visita la base de dades creada durant les últimes classes i escriu
en un fitxer mysqlinsertzoo.sql les instruccions per inserir 5 registres a
cada taula.

*/


	--> Insertamos 5 registros para tener datos con los que trabajar.


			--> tabla zoo 

				INSERT INTO zoo (id_zoo, nom_zoo, ciutat_zoo, pais_zoo, pressupost_zoo, grandaria_zoo) VALUES
				(1, 'Zoo de Barcelona', 'Barcelona', 'España', 1000000, 2000),
				(2, 'Safari Park', 'Madrid', 'España', 1200000, 5000),
				(3, 'African Zoo', 'Cairo', 'Egipto', 1500000, 8000),
				(4, 'Wildlife World', 'Paris', 'Francia', 900000, 3000),
				(5, 'Amazon Rainforest Zoo', 'Rio de Janeiro', 'Brasil', 2000000, 6000);



			--> tabla especie

				INSERT INTO especie (id_especie, nom_vulgar, nom_cientific, familia, en_perill_extincio) VALUES
				(1, 'León', 'Panthera leo', 'Felidae', TRUE),
				(2, 'Tigre', 'Panthera tigris', 'Felidae', TRUE),
				(3, 'Elefante Africano', 'Loxodonta africana', 'Elephantidae', TRUE),
				(4, 'Jirafa', 'Giraffa camelopardalis', 'Giraffidae', FALSE),
				(5, 'Cebra', 'Equus zebra', 'Equidae', FALSE);



			--> tabla animal 

				INSERT INTO animal (id_animal, num_identificacio, sexe, any_naixement, pais_origen, continent, id_zoo, id_especie) VALUES
				(1, 1001, 'female', 2018, 'Sudáfrica', 'Africa', 1, 1),
				(2, 1002, 'male', 2017, 'India', 'Asia', 2, 2),
				(3, 1003, 'female', 2015, 'Egipto', 'Africa', 3, 3),
				(4, 1004, 'female', 2019, 'Brasil', 'America', 4, 4),
				(5, 1005, 'male', 2020, 'Namibia', 'Africa', 5, 5);


--a) Incrementa en un 10% el pressupost del zoològic amb animals femenins del continent africà.


	UPDATE zoo
	SET pressupost_zoo = pressupost_zoo * 1.10 
	WHERE id_zoo IN (
    	SELECT id_zoo
    	FROM animal
    	WHERE sexe = 'female' 
    	AND continent = 'Africa'
    	DISTINCT id_zoo -- hace que id_zoo aparezca solo una vez, eliminando los duplicados
	);


----------------------------------------------------------------------------------------------------------------------------------------------


--b) Esborra un dels zoològics i comprova si s'han eliminat també els animals associats.


	DELETE FROM zoo
	WHERE id_zoo = 1; -- (zoo de Barcelona)
	
	--> Se eliminara toda la informacion relacionada en otras tablas gracias a ON DELETE CASCADE


----------------------------------------------------------------------------------------------------------------------------------------------


--c) Esborra una espècie de la base de dades i comprova si els animals associats continuen presents o si s'han esborrat.


	DELETE FROM especie
	WHERE id_especie = 1; -- (Leon)

	--> Se eliminara toda la informacion relacionada en otras tablas gracias a ON DELETE CASCADE
