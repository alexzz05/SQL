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

-- >> Comprovació
SHOW DATABASES;
SHOW TABLES;
DESCRIBE herois;
DESCRIBE mascares;
DESCRIBE armes;

----------------------------------------------------------------------------------

/*

a) Amb la taula key_column_usage de la base de dades
information_schema consulta quines són les columnes que actuen com a
clau primària i com a clau forana a la base de dades hyrule.


*/

-- Para las claves primarias:

SELECT 
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.key_column_usage -- 'key_column_usage' almacena inormacion sobre las claves
WHERE TABLE_SCHEMA = 'hyrule' AND CONSTRAINT_NAME = 'PRIMARY';

-- Para las claves foraneas:

SELECT 
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.key_column_usage -- 'key_column_usage' almacena inormacion sobre las claves
WHERE TABLE_SCHEMA = 'hyrule' AND REFERENCED_TABLE_NAME IS NOT NULL;


/*

b) Crea la consulta SELECT que retorni el mateix resultat que fent un
SHOW GLOBAL VARIABLES LIKE '%log%';.

*/

SELECT * 
FROM information_schema.global_variables
WHERE VARIABLE_NAME LIKE '%log%';

/*

c) Crea la consulta SELECT que retorni el mateix resultat que fent un
DESCRIBE 'hyrule';.

*/

-- Sleccionamos manualmente todos los datos que nos proporcionaria un DESCRIBE

SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE, IS_NULLABLE, COLUMN_DEFAULT, COLUMN_KEY
FROM information_schema.columns
WHERE TABLE_SCHEMA = 'hyrule';
