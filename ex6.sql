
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
	nom_cientific VARCHAR(30),
	familia VARCHAR(20),
	en_perill_extincio BOOLEAN
);

CREATE TABLE animal(
	id_animal INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	num_identificacio INT UNSIGNED NOT NULL,
	sexe ENUM('male','female'),
	any_naixement SMALLINT,
	pais_origen VARCHAR(20),
	continent VARCHAR(15),
	id_zoo INT NOT NULL,
	id_especie INT NOT NULL,
	FOREIGN KEY (id_zoo) REFERENCES zoo(id_zoo),
	FOREIGN KEY (id_especie) REFERENCES especie(id_especie)
);
