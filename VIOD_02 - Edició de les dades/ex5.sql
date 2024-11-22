

CREATE TABLE regio (
	id_regio INT AUTO_INCREMENT PRIMARY KEY,
	nom_regio VARCHAR(10) NOT NULL
);

CREATE TABLE provincia (
	codi_provincia INT AUTO_INCREMENT PRIMARY KEY,
	nom_provincia VARCHAR(15) NOT NULL,
	regio_id INT UNSIGNED, FOREIGN KEY (regio_id) REFERENCES regio(id_regio)
);
	
CREATE TABLE localitat (
	codi_localitat INT AUTO_INCREMENT PRIMARY KEY,
	nom_localitat VARCHAR(15) NOT NULL,
	provincia_id INT UNSIGNED, FOREIGN KEY (provincia_id) REFERENCES provincia(codi_provincia)
);

CREATE TABLE empleat (
	id_empleat INT AUTO_INCREMENT PRIMARY KEY,
	dni_empleat VARCHAR(9) NOT NULL,
	nom_empleat VARCHAR(15) NOT NULL,
	telefon_empleat VARCHAR(15),
	salari INT UNSIGNED,
	localitat_id INT UNSIGNED, FOREIGN KEY (localitat_id) REFERENCES localitat(id_localitat)
);
