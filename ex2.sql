
CREATE TABLE mechanics (

	dni VARCHAR(9) PRIMARY KEY,
	nom VARCHAR(15),
	edat TINYINT(100)

);

CREATE TABLE vehicles (

	matricula VARCHAR(8),
	propietari VARCHAR(15),
	marca VARCHAR(9),
	reparat_per VARCHAR(9) UNSIGNED,

	PRIMARY KEY (matricula),
	FOREIGN KEY (reparat_per) REFERENCES mechanics(dni)
);

