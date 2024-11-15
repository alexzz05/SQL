-- Creem la taula clients i pagaments_pendents

CREATE TABLE clients (
	dni CHAR(9) PRIMARY KEY,
	nom VARCHAR(50),
	direccio VARCHAR(50)
);

CREATE TABLE pagaments_pendents (
	codi INTEGER AUTO_INCREMENT PRIMARY KEY,
	dni CHAR(9),
	import DOUBLE,
	FOREIGN KEY (dni) REFERENCES clients(dni),
	ON DELETE NO ACTION,
	ON UPDATE NO ACTION
);

-- Inserim un client i dos pagaments pendents

INSERT INTO clients VALUES ('55667788G','Pikachu','C\ Pueblo paleta, 22');
INSERT INTO pagaments_pendents (dni, import) VALUES ('55667788G', 467);
INSERT INTO pagaments_pendents (dni, import) VALUES ('55667788G', 56.7);


-- a) Intentem esborrar el client i no es possible.

	DELETE FROM clients WHERE dni = '55667788G';
/*
	La restricción ON DELETE NO ACTION significa que no se puede eliminar 
	un registro de la tabla clients si existen registros relacionados en la 
	tabla pagaments_pendents. Es decir, cuando intentas eliminar un cliente 
	que tiene pagaments pendents asociados, el sistema no permite la eliminación
*/

-- b) Intentem modificar el dni del client i no ho permet.

	UPDATE clients
	SET dni = '12345678A'
	WHERE dni = '55667788G';
/*
	La restricción ON UPDATE NO ACTION significa que no se puede actualizar 
	el valor del dni en la tabla clients si existen registros en la tabla 
	pagaments_pendents que dependan de ese dni
*/

-- c) Intentem esborrar la taula clients i tampoc podem.

	DROP TABLE clients;
/*
	Para eliminar la tabla clients, primero debes eliminar los registros 
	dependientes o usar ON DELETE CASCADE para eliminar automáticamente 
	los registros de pagaments_pendents cuando eliminas un cliente.
*/
