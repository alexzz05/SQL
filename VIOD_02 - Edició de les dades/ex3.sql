
-- Creem la taula mechanics

CREATE TABLE mechanics (
    dni VARCHAR(9) PRIMARY KEY,
    nom VARCHAR(15) NOT NULL,
    edat TINYINT UNSIGNED
);

-- Creem la taula vehicles

CREATE TABLE vehicles (
    matricula VARCHAR(8) PRIMARY KEY,
    propietari VARCHAR(15) NOT NULL,
    marca VARCHAR(9) NOT NULL,
    reparat_per VARCHAR(9) NOT NULL,
    FOREIGN KEY (reparat_per) REFERENCES mechanics(dni)
    ON UPDATE SET NULL    --> Si se modifica el dni del mecanico, se pone en NULL en vehicles
    ON DELETE SET NULL    --> Si eliminamos un mecanico, se pone en NULL en vehicles
);


--a)Comprova el resultat d'executar les insercions,actualitzacions i esborrats que s'han fet en les dos activitats anteriors.

	--> Insertamos algunos mecanicos:

		INSERT INTO mechanics (dni, nom, edat) VALUES ('12345678A', 'Juan', 45);
		INSERT INTO mechanics (dni, nom, edat) VALUES ('23456789B', 'Maria', 38);

	--> Insertamos algunos vehiculos con sus mecanicos asignados:

		INSERT INTO vehicles (matricula, propietari, marca, reparat_per) 
		VALUES ('ABC1234', 'Carlos', 'Toyota', '12345678A');  --> Reparado por Juan

		INSERT INTO vehicles (matricula, propietari, marca, reparat_per) 
		VALUES ('DEF5678', 'Ana', 'Honda', '23456789B');  --> Reparado por Maria

	--> Consultamos las tablas:

		SELECT * FROM vehicles;

	--> Actualizamos datos:

 		--Actualizamos el dni de Juan (mecanico)

			UPDATE mechanics 
			SET dni = '11111111X' 
			WHERE dni = '12345678A';

	--> Eliminamos un mecanico:

  		--Eliminamos Maria
	
			DELETE FROM mechanics WHERE dni = '23456789B';

	--> Comprobamos:

		SELECT * FROM vehicles;


