-- == PREPARACIÓN ==
DROP DATABASE IF EXISTS hyrule;
CREATE DATABASE hyrule;
USE hyrule;

CREATE TABLE herois (
	id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
	nom VARCHAR(25),
	edat INT UNSIGNED
);

CREATE TABLE mascares (
	id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
	nom VARCHAR(25),
	color VARCHAR(15)
);

CREATE TABLE armes (
	id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
	nom VARCHAR(25),
	poder INT UNSIGNED
);

INSERT INTO herois (nom,edat) VALUES  ('superman', 352), ('spiderman', 21);
INSERT INTO mascares (nom, color) VALUES ('majora', 'marró'), ('rupies', 'verd');
INSERT INTO armes (nom, poder) VALUES ('espasa mestra', 100), ('arc', 40);

----------------------------------------------------------------------------------
/*

a) Crea tres rols, DOCTOR amb els privilegis SELECT i UPDATE sobre la taula
herois, CIENTIFIC amb els privilegis INSERT sobre la taula armes, i
PERIODISTA amb els privilegis SELECT sobre totes les taules.

*/

-- Creamos los roles
CREATE ROLE DOCTOR;
CREATE ROLE CIENTIFIC;
CREATE ROLE PERIODISTA;

-- Asignamos los privilegios a cada rol
GRANT SELECT, UPDATE ON hyrule.herois TO DOCTOR;
GRANT INSERT ON hyrule.armes TO CIENTIFIC;
GRANT SELECT ON hyrule.* TO PERIODISTA;

/*

b) Crea un usuari clark_kent que només es pugui connectar des de ip_client i
un usuari bruce_wayne que es pugui connectar des de qualsevol lloc (%).
Assigna els rols PERIODISTA a clark_kent i CIENTIFIC a bruce_wayne.

*/

CREATE USER 'clark_kent'@'ip_client' IDENTIFIED BY 'password'; -- solo se puede coectar desde la ip cliente


CREATE USER 'bruce_wayne'@'%' IDENTIFIED BY 'password'; -- se puede conectar desde cualquier lugar

-- Asignamos el rol PERIODISTA a clark_kent
GRANT PERIODISTA TO 'clark_kent'@'ip_client';

-- Asignamos el rol CIENTIFIC a bruce_wayne
GRANT CIENTIFIC TO 'bruce_wayne'@'%';

/*

c) Connectat amb l'usuari clark_kent i prova de consultar les taules herois i
mascares.


*/

SELECT * FROM hyrule.herois;


SELECT * FROM hyrule.mascares;

-- Como 'clark_kent' nos deja consultar todas las tablas

/*

d) Connectat amb l'usuari bruce_wayne i prova d’afegir una arma.
Comprova que deixa consultar les armes afegides.


*/

-- Nos conectamos con el usuario 'bruce_wayne'

INSERT INTO hyrule.armes (nom, poder) VALUES ('espada de fuego', 150);


-- Comprobamos que se ha añadido
SELECT * FROM hyrule.armes;


/*

e) Assigna el rol DOCTOR a clark_kent i comprova que pot utilitzar
UPDATE sobre la taula herois.

*/

-- Asignamos el rol DOCTOR a clark_kent
GRANT DOCTOR TO 'clark_kent'@'ip_client';

-- Comprbamos nuestros permisos de UPDATE
UPDATE hyrule.herois SET edat = 350 WHERE nom = 'superman';


/*

f) Connectat amb clark_kent i activa només el rol REPORTER per a la
sessió actual i comprova que ja no pot fer UPDATE sobre la taula herois.

*/

-- Actimavos el rol PERIODISTA para la sesion actual
SET ROLE PERIODISTA;


-- Intentamos un UPDATE
UPDATE hyrule.herois SET edat = 352 WHERE nom = 'superman'; 

-- No nos deja ya que el rol PERIODISTA no tiene permiso de UPDATE.

/*

g) Esborra els usuaris clark_kent i bruce_wayne.


*/

DROP USER 'clark_kent'@'ip_client';

DROP USER 'bruce_wayne'@'%';