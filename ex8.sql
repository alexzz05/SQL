
CREATE TABLE procurador (
	id_procurador INT AUTO_INCREMENT PRIMARY KEY,
	nom_procurador CHAR(15),
	adreça_procurador VARCHAR(30),
	dni_procurador VARCHAR(9)
);

RENAME TABLE procurador TO advocats;


CREATE TABLE client (
	id_client INT AUTO_INCREMENT PRIMARY KEY,
	dni_client VARCHAR(9),
	nom_client CHAR(15),
	adreça_client VARCHAR(30)
);


CREATE TABLE assumpte (
	id_assumpte INT AUTO_INCREMENT PRIMARY KEY,
	periode VARCHAR,
	estat BOOL, 
	id_client INT, FOREIGN KEY (id_client) REFERENCES client(id_client) ON DELETE CASCADE,
	id_procurador INT, FOREIGN KEY (id_procurador) REFERENCES procurador(id_procurador)
);
