
CREATE TABLE mechanics (
	dni VARCHAR(9) PRIMARY KEY,
	nom VARCHAR(15) NOT NULL,
	edat TINYINT UNSIGNED

);

CREATE TABLE vehicles (
	matricula VARCHAR(8) PRIMARY KEY,
	propietari VARCHAR(15) NOT NULL,
	marca VARCHAR(9) NOT NULL,
	reparat_per VARCHAR(9) NOT NULL,
	FOREIGN KEY (reparat_per) REFERENCES mechanics(dni)
);

