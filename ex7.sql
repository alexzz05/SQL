
CREATE DATABASE bestiari;
USE bestiari;

CREATE TABLE animals (
nom VARCHAR (20),
tipus VARCHAR (20),
raça VARCHAR (20),
pes INTEGER,
color VARCHAR (20)
);

DESCRIBE animals;

CREATE TABLE encanteris(
	data_encanteri DATE,
	nom_mag CHAR(15),
	id_anima_encantat INT,
	FOREIGN KEY (id_anima_encantat) REFERENCES animals(id)
);


ALTER TABLE animals ADD id INT PRIMARY KEY (nom);
