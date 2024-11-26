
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
