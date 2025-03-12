
-- ------------							    ------------ --
-- ------------ 1.1 Gestió d’usuaris locals ------------ --
-- ------------								------------ -- 



/*
	1) Crea l’usuari alien@localhost amb permisos de només connexió a MySQL.
	Comprova que s’hagi creat l’usuari amb els seus permisos corresponents.
*/


-- Crear el usuario alien@localhost con permisos de solo conexión
CREATE USER 'alien'@'localhost' IDENTIFIED BY 'romulus24';


-- Aplicar los cambios
FLUSH PRIVILEGES;

-- Comprobar los permisos del usuario
SHOW GRANTS FOR 'alien'@'localhost';



/*
	2) Crea l’usuari clark@localhost identificat amb contrasenya i amb permisos de només connexió.
	Comprova que s’hagi creat l’usuari amb els seus permisos corresponents.
*/


CREATE USER 'clark'@'localhost' IDENNTIFIED BY 'man_of_steel'


-- Aplicar los cambios
FLUSH PRIVILEGES;

-- Comprobar los permisos del usuario
SHOW GRANTS FOR 'clark'@'localhost';


/*
	3) Dona a clark permisos de SELECT sobre la taula tripulants.
	Comprova els permisos de clark i verifica que pot consultar la taula tripulants. 
*/


GRANT SELECT ON galaxia.TRIPULANTS TO 'clark'@'localhost';


-- Aplicar los cambios
FLUSH PRIVILEGES;

-- Comprobar los permisos de clark
SHOW GRANTS FOR 'clark'@'localhost';


-- Comprobacionn SELECT
SELECT * FROM galaxia.TRIPULANTS;


/*
	4) Dona a alien permisos de SELECT, INSERT i UPDATE sobre totes les taules de la base de dades galaxia amb opció GRANT.
	Comprova els permisos de alien.
*/


GRANT SELECT, INSERT, UPDATE ON galaxia.* TO 'alien'@'localhost' WITH GRANT OPTION;


-- Aplicar los cambios
FLUSH PRIVILEGES;

-- Comprobar los permisos de alien
SHOW GRANTS FOR 'alien'@'localhost';


/*
	5) Connecta't com a alien i concedeix a clark permisos de selecció sobre la taula naus.
	Comprova els permisos de clark.
*/


-- mysql -u alien -p

-- una vez loggeados como 'alien'

GRANT SELECT ON galaxia.NAUS TO 'clark'@'localhost';


-- Aplicar los cambios
FLUSH PRIVILEGES;


-- mysql -u clark -p


SHOW GRANTS FOR 'clark'@'localhost';


SELECT * FROM galaxia.NAUS;

