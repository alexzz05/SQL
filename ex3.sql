
CREATE TABLE alumne (
	num_matricula VARCHAR(9) PRIMARY KEY,
	data_naixement DATE,
	telefon VARCHAR(15),
	nom_alum VARCHAR(50) NOT NULL
);

CREATE TABLE assignatura (
	codi VARCHAR(10) PRIMARY KEY,
	nom_assig VARCHAR(15) NOT NULL
);

CREATE TABLE profesor (
	id_prof INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nif_prof VARCHAR(15) NOT NULL,
	nom VARCHAR(15) NOT NULL,
	telefon VARCHAR(15) NOT NULL
);

CREATE TABLE alumne_assignatura (
	num_matricula VARCHAR(9) PRIMARY KEY,
	codi VARCHAR(10) NOT NULL,
	FOREIGN KEY (num_matricula) REFERENCES alumne(num_matricula),
	FOREIGN KEY (codi) REFERENCES assignatura(codi)
);
