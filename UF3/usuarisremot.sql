
-- ------------							    ------------ --
-- ------------ 1.2 Gestió d’usuaris remots ------------ --
-- ------------								------------ -- 


/*
	6) Crea un usuari remot et@192.168.?.? amb permisos de INSERT sobre totes les taules de galaxia.
	Substitueix aquesta IP per una IP vàlida en el teu entorn i comprova els permisos de et des de root i 
	fent un INSERT a tripulants des de la pròpia màquina client, connectat amb et.

*/

-- Crear el usuario con una contraseña segura
CREATE USER 'et'@'192.168.X.X' IDENTIFIED BY 'password_segura';

-- Otorgar permisos de INSERT sobre todas las tablas de galaxia
GRANT INSERT ON galaxia.* TO 'et'@'192.168.X.X';

-- Aplicar los cambios
FLUSH PRIVILEGES;


-- ----------------- cambiar a root

SHOW GRANTS FOR 'et'@'192.168.X.X';

--debe mostrar:
 -- GRANT INSERT ON `galaxia`.* TO 'et'@'192.168.X.X'


-- Probar la conexion como 'et' desde la maquia remota

-- nos itentamos conectar a Mysql de manera remota:
 -- mysql -u et -h <IP_DEL_SERVIDOR_MYSQL> -p


USE galaxia;

-- Intentar insertar un nuevo tripulante
INSERT INTO TRIPULANTS (nom, càrrec) VALUES ('E.T.', 'Explorador galactico');

-- Verificar si se insertó correctamente
SELECT * FROM TRIPULANTS;
