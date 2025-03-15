
-- ------------				    ------------ --
-- ------------ 1.2 Gestió d’usuaris remots ------------ --
-- ------------				    ------------ -- 


/*
	6) Crea un usuari remot et@192.168.?.? amb permisos de INSERT sobre totes les taules de galaxia.
	Substitueix aquesta IP per una IP vàlida en el teu entorn i comprova els permisos de et des de root i 
	fent un INSERT a tripulants des de la pròpia màquina client, connectat amb et.

*/

CREATE USER 'et'@'IP_VALIDA' IDENTIFIED BY 'mi_casa';

GRANT INSERT ON galaxia.* TO 'et'@'IP_VALIDA';

-- Aplicamos los cambios
FLUSH PRIVILEGES;


-- ----------------- cambiar a root

SHOW GRANTS FOR 'et'@'IP_VALIDA';



-- para probar la conexion como 'et' desde la maquia remota:

-- nos itentamos conectar a Mysql de manera remota:
 -- mysql -u et -h <IP_DEL_SERVIDOR_MYSQL> -p


USE galaxia;


INSERT INTO TRIPULANTS (nom, càrrec) VALUES ('E.T.', 'Explorador');

--comprobamos que se hayan insertado los datos
SELECT * FROM TRIPULANTS;


/*
	7) Dona a et permisos de SELECT sobre els camps nom i càrrec de la taula tripulants.
	Comprova els permisos de et i connectat amb ell per realitzar un SELECT sobre nom i càrrec de tripulants.


*/


GRANT SELECT (nom, càrrec) ON galaxia.tripulants TO 'et'@'IP_VALIDA';

-- Aplicamos los cambios
FLUSH PRIVILEGES;

SHOW GRANTS FOR 'et'@'IP_VALIDA';


-- nos conectamos com et
-- mysql -u et -h <IP_DEL_SERVIDOR_MYSQL> -p

USE galaxia;

SELECT nom, càrrec FROM tripulants;

