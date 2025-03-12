
-- ------------				    ------------ --
-- ------------ 1.1 Gestió d’usuaris locals ------------ --
-- ------------				    ------------ -- 



/*
	1) Crea l’usuari alien@localhost amb permisos de només connexió a MySQL.
	Comprova que s’hagi creat l’usuari amb els seus permisos corresponents.
*/


CREATE USER 'alien'@'localhost' IDENTIFIED BY 'romulus24';


-- Aplicamos los cambios
FLUSH PRIVILEGES;


SHOW GRANTS FOR 'alien'@'localhost';



/*
	2) Crea l’usuari clark@localhost identificat amb contrasenya i amb permisos de només connexió.
	Comprova que s’hagi creat l’usuari amb els seus permisos corresponents.
*/


CREATE USER 'clark'@'localhost' IDENTIFIED BY 'man_of_steel';


-- Aplicamos los cambios
FLUSH PRIVILEGES;


SHOW GRANTS FOR 'clark'@'localhost';


/*
	3) Dona a clark permisos de SELECT sobre la taula tripulants.
	Comprova els permisos de clark i verifica que pot consultar la taula tripulants. 
*/


GRANT SELECT ON galaxia.TRIPULANTS TO 'clark'@'localhost';


-- Aplicamos los cambios
FLUSH PRIVILEGES;


SHOW GRANTS FOR 'clark'@'localhost';


-- Comprobacion con SELECT
SELECT * FROM galaxia.TRIPULANTS;


/*
	4) Dona a alien permisos de SELECT, INSERT i UPDATE sobre totes les taules de la base de dades galaxia amb opció GRANT.
	Comprova els permisos de alien.
*/


GRANT SELECT, INSERT, UPDATE ON galaxia.* TO 'alien'@'localhost' WITH GRANT OPTION;


-- Aplicamos los cambios
FLUSH PRIVILEGES;


SHOW GRANTS FOR 'alien'@'localhost';


/*
	5) Connecta't com a alien i concedeix a clark permisos de selecció sobre la taula naus.
	Comprova els permisos de clark.
*/


-- mysql -u alien -p

-- una vez loggeados como 'alien'

GRANT SELECT ON galaxia.NAUS TO 'clark'@'localhost';


-- Aplicamos los cambios
FLUSH PRIVILEGES;


-- mysql -u root -p


SHOW GRANTS FOR 'clark'@'localhost';


SELECT * FROM galaxia.NAUS;

