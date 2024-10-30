
CREATE TABLE alumne (
	num_matricula VARCHAR(9) PRIMARY KEY,
	data_naixement DATE,
	telefon INT,
	nom VARCHAR
);

CREATE TABLE assignatura (
	codi VARCHAR(10) PRIMARY KEY,
	nom CHAR(15)
);

CREATE TABLE profesor (
	id_p VARCHAR(10) PRIMARY KEY,
	nif_p CHAR(15),
	nom VARCHAR(15),
	telefon INT
);

CREATE TABLE alumne_assignatura (
	num_matricula VARCHAR(9)
	codi VARCHAR(10) 
);