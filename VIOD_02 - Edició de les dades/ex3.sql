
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
    ON UPDATE SET NULL    -- Si modificamos el dni del mecanico, se pone en NULL en vehiculos
    ON DELETE SET NULL    -- Si eliminamos un mecanico, se pone en NULL en vehiculos
);

/*

Comprova el resultat d'executar les insercions,
actualitzacions i esborrats que s'han fet en les dos activitats anteriors.

*/	--> Insertamos algunos mecanicos.

		INSERT INTO mechanics (dni, nom, edat) VALUES ('12345678A', 'Juan', 45);
		INSERT INTO mechanics (dni, nom, edat) VALUES ('23456789B', 'Maria', 38);

	--> Insertamos algunos vehiculos con sus mecanicos asignados.

		INSERT INTO vehicles (matricula, propietari, marca, reparat_per) 
		VALUES ('ABC1234', 'Carlos', 'Toyota', '12345678A');  --> vehiculo reparado por Juan

		INSERT INTO vehicles (matricula, propietari, marca, reparat_per) 
		VALUES ('DEF5678', 'Ana', 'Honda', '23456789B');  --> vehiculo reparado por Maria

	--> Consultamos las tablas.

		SELECT * FROM vehicles;

	--> Actualizamos datos.

 		-- Actualizar el dni de Juan

			UPDATE mechanics 
			SET dni = '11111111X' 
			WHERE dni = '12345678A';

			/*
			Al intentar actualizar los datos de la table mechanics se produce el error "NOT NULL constraint falied: vehicles.reparat_per". 
			Esto se debe a que cuando modificamos un registro de la tabla mechanics, tambien afecta al campo reparat_per (definido como NOT NULL) de la table vehicles.
			Esto produce un error ya que la foreign key esta definida como ON UPDATE SET NULL, lo cual contradice al NOT NULL. 
			*/

	--> Eliminamos un mecanico.

  		--Eliminar el mecanico Maria
	
			DELETE FROM mechanics WHERE dni = '23456789B';

			/*
			Al hacer esto nos encontramos con el mismo error que en el apartado anterior. Esto se debe a que tanto si modificamos el dato como si lo eliminamos lo va a intentar poner a NULL.
			(Esto lo causa el ON UPDATE/DELETE SET NULL). Que, de nuevo, es incompatible con ek NOT NULL definido en reparat_per.
			*/

	--> Comprobamos.

		SELECT * FROM vehicles;

