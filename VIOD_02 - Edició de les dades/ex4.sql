
CREATE TABLE alumne (
	num_matricula VARCHAR(9) PRIMARY KEY,
	data_naixement DATE,
	telefon VARCHAR(15),
	nom_alum VARCHAR(50) NOT NULL
);

CREATE TABLE assignatura (
	codi VARCHAR(10) PRIMARY KEY,
	nom_assig VARCHAR(15) NOT NULL
);

CREATE TABLE profesor (
	id_prof INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nif_prof VARCHAR(15) NOT NULL,
	nom VARCHAR(15) NOT NULL,
	telefon VARCHAR(15) NOT NULL
);

CREATE TABLE alumne_assignatura (
	num_matricula VARCHAR(9),
	codi VARCHAR(10) NOT NULL,
	PRIMARY KEY (num_matricula, codi), --> clave primaria compuesta, formada por dos campos. Esto hace que un alumno no pueda inscribirse mas de una vez en la misma asignatura.
	FOREIGN KEY (num_matricula) REFERENCES alumne(num_matricula) ON DELETE CASCADE ON UPDATE CASCADE,
	FOREIGN KEY (codi) REFERENCES assignatura(codi)
);



--a) Insereix un professor amb el nom de Joel Miller.

	INSERT INTO profesor (id_prof, nif_prof, nom, telefon) 
	VALUES (1,'12345678A', 'Joel Miller', '612345678');


--b) Insereix 2 assignatures que imparteixi Joel Miller.

	--> Insertamos primera asignatura

		INSERT INTO assignatura (codi, nom_assig)
		VALUES ('MAT101', 'Matemàtiques');

	--> Insertamos segunda asignatura

		INSERT INTO assignatura (codi, nom_assig)
		VALUES ('FIS101', 'Física');


	/*Con esto habriamos creado 2 asignaturas pero no sabemos quien las imparte. Para relacionar las asignaturas 
	con un profesor, en este caso Joel Miller, haria falta una tabla que relacionara estas tos entidades.
	*/

		--> Creamos la tabla profesor_asignantura

			CREATE TABLE profesor_assignatura (
    			id_prof INT UNSIGNED,
    			codi VARCHAR(10),
    			PRIMARY KEY (id_prof, codi),
    			FOREIGN KEY (id_prof) REFERENCES profesor(id_prof),
    			FOREIGN KEY (codi) REFERENCES assignatura(codi)
			);


			/*
			Ahora tenemos la nueva tabla vacia. Para rellenar la informacion que corresponde a 
			las asignaturas que imparte cada profesor insertamos lo siguiente.
			*/

			--> Asociamos Joel Miller con la asignatura "Matemàtiques"

				INSERT INTO profesor_assignatura (id_prof, codi)
				VALUES (1, 'MAT101');

			--> Asociamos Joel Miller con la asignatura "Física"

				INSERT INTO profesor_assignatura (id_prof, codi)
				VALUES (1, 'FIS101');


--c) Insereix un alumne nou amb el nom d’Ellie Williams.

		INSERT INTO alumne (num_matricula, data_naixement, telefon, nom_alum)
		VALUES ('123456789', '2000-05-15', '612345678', 'Ellie Williams');

/*
d) Insereix 2 matriculacions que ha fet l’Ellie a les 2 assignatures que imparteix Joel Miller. 
   Aquest punt s’ha de fer mitjançant transaccions.
*/

	--> Iniciamos la transacción
		
		START TRANSACTION;

	--> Insertamos la matriculacion de Ellie a la asignatura MAT101 de Joel Miller
		
		INSERT INTO alumne_assignatura (num_matricula, codi)
		VALUES ('123456789', 'MAT101');

	--> Insertamos la matriculacion de Ellie a la asignatura FIS101 de Joel Miller
		
		INSERT INTO alumne_assignatura (num_matricula, codi)
		VALUES ('123456789', 'FIS101');

	--> Confirmamos la transacicon
		
		COMMIT;


--e) Actualitza el camp clau de l’Ellie Williams i esbrina si hi ha hagut algun canvi.

	--> Actualitzamos el número de matrícula de Ellie Williams
		
		UPDATE alumne
		SET num_matricula = '987654321'
		WHERE num_matricula = '123456789';

	--> Comprobamos si hay cambios: 

		SELECT * FROM alumne;

		--> Veremos que el numero de matricula de Ellie ha cambiado y se ha aplicado a todas las tablas.
	

--f) Esborra a l’Ellie de la taula d’alumnes i verifica si hi ha hagut canvis.

	--> Eliminamos a Ellie Williams

		DELETE FROM alumne
		WHERE num_matricula = '987654321';

	--> Comprobamos si Ellie ha sido eliminada de la tabla `alumne`
		
		SELECT * FROM alumne WHERE num_matricula = '987654321';

		--Veremos que la eliminación ha afectado a las tablas que dependen de alumne, como alumne_assignatura.

	/*
	Como hemos configurado la base de datos con actualizaciones y eliminaciones en cascada con ON DELETE CASCADE o ON UPDATE CASCADE),
	la eliminación de Ellie debería haber afectado automáticamente a las tablas que dependen de num_matricula, como alumne_assignatura.
	*/

	--> Comprobamos si el numero de matricula de Ellie ha sido elimiado de la tabla `alumne_assignatura`
		
		SELECT * FROM alumne_assignatura WHERE num_matricula = '987654321';

