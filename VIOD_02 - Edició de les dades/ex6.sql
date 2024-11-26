
CREATE TABLE procurador (
    id_procurador INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom_procurador VARCHAR(15) NOT NULL,
    adreça_procurador VARCHAR(30),
    dni_procurador VARCHAR(9) NOT NULL UNIQUE -- importante para que no se repitan DNIs
);

CREATE TABLE client (
    id_client INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    dni_client VARCHAR(9) NOT NULL UNIQUE,
    nom_client VARCHAR(15) NOT NULL,
    adreça_client VARCHAR(30) NOT NULL
);

CREATE TABLE assumpte (
    id_assumpte INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    periode VARCHAR(20) NOT NULL,
    estat BOOLEAN NOT NULL, 
    id_client INT UNSIGNED NOT NULL,
    id_procurador INT UNSIGNED NOT NULL,
    FOREIGN KEY (id_client) REFERENCES client(id_client) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_procurador) REFERENCES procurador(id_procurador) ON DELETE CASCADE ON UPDATE CASCADE
);

----------------------------------------------------------------------------------------------------------------------------------------------

/*

Visita la base de dades creada durant les últimes classes i escriu
en un fitxer mysqlinsertgavinet.sql les instruccions per inserir 5 registres a
cada taula.

*/


--> Insertamos 5 registros en cada tabla para tener datos con los que trabajar.


	--> tabla procurador

		INSERT INTO procurador (id_procurador, nom_procurador, adreça_procurador, dni_procurador) VALUES
		(1, 'Juan Perez', 'Calle Mayor 1', '12345678A'),
		(2, 'Ana Gomez', 'Avenida Sol 22', '23456789B'),
		(3, 'Luis Martinez', 'Calle Luna 14', '34567890C'),
		(4, 'Maria Lopez', 'Plaza Estrella 7', '45678901D'),
		(5, 'Carlos Ruiz', 'Camino Real 45', '56789012E');

	
	

	--> tabla client

		INSERT INTO client (id_client, dni_client, nom_client, adreça_client) VALUES
		(1, '87654321F', 'Laura Torres', 'Calle Flor 9'),
		(2, '76543210G', 'Pedro Sanchez', 'Avenida Mar 33'),
		(3, '65432109H', 'Carmen Diaz', 'Calle Roca 18'),
		(4, '54321098I', 'Jose Ortiz', 'Camino Verde 2'),
		(5, '43210987J', 'Marta Jimenez', 'Plaza Olivo 10');




	--> tabla assumpte

		INSERT INTO assumpte (id_assumpte, periode, estat, id_client, id_procurador) VALUES
    	(1, '2024-T1', TRUE, 1, 3),  -- cliente 1, procurador 3
    	(2, '2024-T2', FALSE, 2, 4), -- cliente 2, procurador 4
    	(3, '2024-T3', TRUE, 3, 5),  -- cliente 3, procurador 5  		----> supongamos que en "estat", TRUE = activo, FALSE = inactivo
    	(4, '2024-T4', FALSE, 4, 1), -- cliente 4, procurador 1
    	(5, '2025-T1', TRUE, 5, 2);  -- cliente 5, procurador 2


--> Antes de seguir, podemos verificar los datos para comprobar que esta todo correcto

	SELECT * FROM procurador;
	SELECT * FROM client;
	SELECT * FROM assumpte;


----------------------------------------------------------------------------------------------------------------------------------------------

--a) Insereix tres clients amb 3 assumptes associats a cadascun d’ells.


	--> Insertamos los clientes

		INSERT INTO client (id_client, dni_client, nom_client, adreça_client) VALUES
		(6, '65432101K', 'Gabriel López', 'Calle La Paz 15'),
		(7, '98765432Y', 'Sofia Riera', 'Avinguda Llibertat 22'),
		(8, '65498732Z', 'Marc Vidal', 'Plaça Catalunya 5');

	

	--> Insertamos los assumptes 

		-- Asuntos Gabriel López
		
		INSERT INTO assumpte (id_assumpte, periode, estat, id_client, id_procurador) VALUES
		(15, '2024-T1', TRUE, 6, 1), -- cliente 6 (Gabriel López), procurador 1
		(16, '2024-T2', FALSE, 6, 2), -- cliente 6, procurador 2
		(17, '2024-T3', TRUE, 6, 3); -- cliente 6, procurador 3

		-- Asuntos Sofia Riera
		
		INSERT INTO assumpte (id_assumpte, periode, estat, id_client, id_procurador) VALUES
		(18, '2024-T1', FALSE, 7, 2), -- cliente 7 (Sofia Riera), procurador 2
		(19, '2024-T2', TRUE, 7, 3), -- cliente 7, procurador 3
		(20, '2024-T3', FALSE, 7, 4); -- cliente 7, procurador 4

		-- Asuntos Marc Vidal
		
		INSERT INTO assumpte (id_assumpte, periode, estat, id_client, id_procurador) VALUES
		(21, '2024-T1', TRUE, 8, 3), -- cliente 8 (Marc Vidal), procurador 3
		(22, '2024-T2', FALSE, 8, 4), -- cliente 8, procurador 4
		(23, '2024-T3', TRUE, 8, 5); -- cliente 8, procurador 5

----------------------------------------------------------------------------------------------------------------------------------------------


--b) Assigna als advocats 3 assumptes nous (de nova creació o d’altres advocats).

	
	--> Creamos nuevos assumptes y los asignamos a procuradores y clientes ya existentes
		
		INSERT INTO assumpte (id_assumpte, periode, estat, id_client, id_procurador) VALUES
		(24, '2025-T2', TRUE, 3, 1), -- nuevo asunto para el procurador 1, cliente 3
		(25, '2025-T3', FALSE, 4, 2), -- nuevo asunto para el procurador 2, cliente 4
		(26, '2025-T4', TRUE, 5, 3); -- nuevo asunto para el procurador 3, cliente 5
	
	
	--> La otra opcion seria no crear assumptes nuevos y reasignar los ya existentes a procuradores distintos

		-- Reasignar asuntos a diferentes procuradores
		
		UPDATE assumpte
		SET id_procurador = 4 -- reasignado al procurador 4
		WHERE id_assumpte = 1; -- asunto 1 (anteriormente del Procurador 3)

		UPDATE assumpte
		SET id_procurador = 5 -- reasignado al procurador 5
		WHERE id_assumpte = 2; -- asunto 2 (anteriormente del procurador 4)

		UPDATE assumpte
		SET id_procurador = 1 -- reasignado al procurador 1
		WHERE id_assumpte = 3; -- asunto 3 (anteriormente del procurador 5)


----------------------------------------------------------------------------------------------------------------------------------------------


/*

c) Esborra un client i verifica que es borra tota la informació
d’un client (assumptes i advocats relacionats) quan es dona de
baixa.

*/

	
	/*
		Para que al eliminar un cliente o procurador, se elimine tambien toda su informacion
		relacionada en otras tablas es necesario definir ON DELETE CASCADE en las FOREIGN KEY 
		de la tabla assumptes que hacen referencia a los id(PRIMARY KEY) de clientes y procuradores

		Si volvemos atras en el codigo a la parte de la creacion de las tablas vemos que esta definido correctamente

	*/

	--> Eliminamos un cliente

		DELETE FROM client WHERE id_client = 6;

	
	--> Verificamos que el cliente ha sido eliminado
		
		SELECT * FROM client;

	
	--> Verificamos que los asuntos relacionados con el cliente se han eliminado
		
		SELECT * FROM assumpte;
