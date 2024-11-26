
CREATE TABLE regio (
	id_regio INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nom_regio VARCHAR(20) NOT NULL
);

CREATE TABLE provincia (
	codi_provincia INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nom_provincia VARCHAR(20) NOT NULL,
	regio_id INT UNSIGNED, FOREIGN KEY (regio_id) REFERENCES regio(id_regio)
	ON DELETE CASCADE --> importante para aplicar cambios en las tablas referenciadas
	ON UPDATE CASCADE --> importante para aplicar cambios en las tablas referenciadas
);
	
CREATE TABLE localitat (
	codi_localitat INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nom_localitat VARCHAR(20) NOT NULL,
	provincia_id INT UNSIGNED, FOREIGN KEY (provincia_id) REFERENCES provincia(codi_provincia)
	ON DELETE CASCADE --> importante para aplicar cambios en las tablas referenciadas
	ON UPDATE CASCADE --> importante para aplicar cambios en las tablas referenciadas
);

CREATE TABLE empleat (
	id_empleat INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	dni_empleat VARCHAR(9) NOT NULL UNIQUE, --> importante añadir UNIQUE para evitar DNIs duplicados
	nom_empleat VARCHAR(20) NOT NULL,
	telefon_empleat VARCHAR(20),
	salari INT UNSIGNED NOT NULL,
	localitat_id INT UNSIGNED, FOREIGN KEY (localitat_id) REFERENCES localitat(codi_localitat)
	ON DELETE CASCADE --> importante para aplicar cambios en las tablas referenciadas
	ON UPDATE CASCADE --> importante para aplicar cambios en las tablas referenciadas
);

----------------------------------------------------------------------------------------------------------------------------------------------

/*

 Visita la base de dades creada durant les últimes classes i escriu
en un fitxer mysqlinsertfeina.sql les instruccions per inserir 5 registres a
cada taula.

*/


--> Insertamos 5 registros en cada tabla para tener datos con los que trabajar.


	--> tabla regio

		INSERT INTO regio (id_regio, nom_regio)
		VALUES
		(1, 'Catalunya'),
		(2, 'Andalucia'),
		(3, 'Galicia'),
		(4, 'Castilla y León'),
		(5, 'Castilla La Mancha');
	
	

	--> tabla provincia (cada provincia pertenece a una region)

		INSERT INTO provincia (codi_provincia, nom_provincia, regio_id) 
		VALUES
		(1, 'Barcelona', 1),   -- Catalunya
		(2, 'Sevilla', 2),     -- Andalucia
		(3, 'A Coruña', 3),    -- Galicia
		(4, 'León', 4),        -- Castilla y León
		(5, 'Toledo', 5);      -- Castilla La Mancha



	--> tabla localitat (cada localidad pertenece a una provincia)

		INSERT INTO localitat (codi_localitat, nom_localitat, provincia_id) 
		VALUES
		(1, 'Hospitalet', 1),        -- Barcelona, Catalunya
		(2, 'Dos Hermanas', 2),      -- Sevilla, Andalucia
		(3, 'Santiago', 3),          -- A Coruña, Galicia
		(4, 'Ponferrada', 4),        -- León, Castilla y León
		(5, 'Talavera', 5);          -- Toledo, Castilla La Mancha



	--> tabla empleat (cada empleado pertenece a una localidad)

		INSERT INTO empleat (id_empleat, dni_empleat, nom_empleat, telefon_empleat, salari, localitat_id) 
		VALUES
		(1, '12345678A', 'Jordi Grau', '934567890', 32000, 1),   -- L'Hospitalet, Barcelona
		(2, '23456789B', 'Manuel López', '954123456', 19000, 2), -- Dos Hermanas, Sevilla
		(3, '34567890C', 'Ana Freire', '981654321', 25000, 3),   -- Santiago, A Coruña
		(4, '45678901D', 'Carlos González', '987345678', 72000, 4), -- Ponferrada, León
		(5, '56789012E', 'María Jiménez', '925765432', 35000, NULL); -- Sin localidad asignada


--> Antes de seguir, podemos verificar los datos para comprobar que esta todo correcto

	SELECT * FROM regio;
	SELECT * FROM provincia;
	SELECT * FROM localitat;
	SELECT * FROM empleat;

----------------------------------------------------------------------------------------------------------------------------------------------

--a) Esborra totes les localitats que no tinguin empleats.


	--> Antes de realizar cualquier borrado, siempre esta bien comprobar con un SELECT previamente

	SELECT * FROM localitat
	WHERE codi_localitat NOT IN (
    	SELECT DISTINCT localitat_id --> Nota: El DISTINCT no es necesario en este ejercicio
    	FROM empleat
    	WHERE localitat_id IS NOT NULL
	);

	/* Esto dara como output lo siguiente:

		+----------------+---------------+--------------+
		| codi_localitat | nom_localitat | provincia_id |
		+----------------+---------------+--------------+
		| 5              | Talavera      | 5            |
		+----------------+---------------+--------------+
	*/

	/*

	Explicacion del codigo:

	SELECT * FROM localitat                 -- Selecciona todos los registros de la tabla "localitat"
	WHERE codi_localitat NOT IN (           -- Filtra los registros donde "codi_localitat" NO este en la lista generada por la subconsulta
    	SELECT DISTINCT localitat_id        -- Subconsulta: obtiene una lista de valores únicos (DISTINCT) de "localitat_id"
    	FROM empleat                        -- De la tabla "empleat"
    	WHERE localitat_id IS NOT NULL      -- Considera solo las localidades asignadas (excluye valores NULL)
	);


	*/

	--> Una vez confirmamos que esa es la provincia a la que no pertenece ningun empleado
	--  procedemos con la eliminacion del registro.

	
	DELETE FROM localitat --> cambiamos SELECT por DELETE
	WHERE codi_localitat NOT IN (		
    	SELECT DISTINCT localitat_id 	
    	FROM empleat 							
    	WHERE localitat_id IS NOT NULL 			
	);								


/*

----------------------------------------------------------------------------------------------------------------------------------------------

Ejemplo funcionamiento operador NOT IN :

frutas
+----+--------+
| id | nombre |
+----+--------+
|  1 | Manzana|
|  2 | Plátano|
|  3 | Uva    |
|  4 | Fresa  |
+----+--------+

SELECT * FROM frutas
WHERE nombre NOT IN ('Manzana', 'Fresa');

El operador NOT IN evalua la columna "nombre" y filtra las filas donde el nombre de la fruta NO coincide con "Manzana" ni "Fresa"

La consulta devolvera lo siguiente:

+----+--------+
| id | nombre |
+----+--------+
|  2 | Plátano|
|  3 | Uva    |
+----+--------+

----------------------------------------------------------------------------------------------------------------------------------------------

*/


--b) Esborra els empleats amb un sou superior a 70000€

	/*
		Al hacer este paso manejamos informacion delicada asi que, de nuevo, podemos repetir la consulta
		primero con un SELECT y luego finalmente procedemos con la eliminacion con un DELETE.

		En este caso yo voy a utilizar transacciones. Estas permiten confirmar los cambios en caso de estar satisfechos
		a la vez que nos dan la seguridad de saber que podemos revertir los cambios.

	*/
	

	START TRANSACTION;

	DELETE FROM empleat
	WHERE salari > 70000;

	
	COMMIT; --> Si creemos que todo ha salido correctamente

	
	ROLLBACK; --> Si algo ha salido mal y/o queremos deshacer los cambios


----------------------------------------------------------------------------------------------------------------------------------------------



--c) Estableix a 50000€ el sou dels empleats que han nascut a Barcelona.
		
		--Nota: Todo lo que sea informacion delicada se podria hacer con transacciones
	
	/*
		En este caso, solo ha una localidad que pertenece a Barcelona, asi que se podria cambiar manualmente.
		Sin embargo, si hubiera muchos empleados que viven en varias localidades y todas pertenecientes a Barcelona
		la manera adecuada de hacerlo seria la siguiente:

	*/

	--> Actualizamos los salarios de los empleados a 50000€ solo para aquellos empleados que nacieron en localidades dentro de la provincia de Barcelona

		UPDATE empleat
		SET salari = 50000
		WHERE localitat_id IN (
    		-- Subconsulta: Obtenemos las localidades que pertenecen a provincias especificas
    		SELECT codi_localitat
    		FROM localitat
    		WHERE provincia_id IN (
        		-- Subconsulta anidada: Obtenemos el ID de la provincia "Barcelona"
        		SELECT codi_provincia
        		FROM provincia
        		WHERE nom_provincia = 'Barcelona'
    		)
		);

----------------------------------------------------------------------------------------------------------------------------------------------


--d) Incrementa un 20% el sou dels empleats amb un sou inicial inferior a 20000€.

		--Nota: Todo lo que sea informacion delicada se podria hacer con transacciones

	
	UPDATE empleat
	SET salari = salari * 1.2 --> igualamos "salari" a su valor anterior mas un 20%
	WHERE salari < 20000;

	
	--> Con esto vemos que el salario de Manuel Lopez pasa a ser 22800 cuando antes era 19000.