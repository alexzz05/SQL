
CREATE TABLE CLIENTS (
    dni VARCHAR(9) NOT NULL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    adreça VARCHAR(50) NOT NULL,
    telefon VARCHAR(20) NOT NULL
);

CREATE TABLE COMANDES (
    num_comanda INT NOT NULL PRIMARY KEY,
    preu_total DECIMAL(10, 2),
    data DATETIME NOT NULL,
    estat VARCHAR(50),
    dni_client VARCHAR(20) UNIQUE,
    FOREIGN KEY (dni_client) REFERENCES CLIENTS(dni)
);

CREATE TABLE PIZZES (
    id INT NOT NULL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    preu_base DECIMAL(10, 2) NOT NULL
);

CREATE TABLE MASSES (
    id INT NOT NULL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    preu DECIMAL(10, 2) NOT NULL
);

CREATE TABLE AL_LERGOGENS (
    id INT NOT NULL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    descripcio TEXT
);

CREATE TABLE TIPUS_INGREDIENTS (
    id INT NOT NULL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    descripcio TEXT
);

CREATE TABLE INGREDIENTS (
    id INT NOT NULL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    preu DECIMAL(10, 2) NOT NULL,
    descripcio TEXT,
    id_tipus INT NOT NULL,
    FOREIGN KEY (id_tipus) REFERENCES TIPUS_INGREDIENTS(id)
);

CREATE TABLE PIZZES_MASSES (
    id_pizza INT NOT NULL,
    id_massa INT NOT NULL,
    PRIMARY KEY (id_pizza, id_massa),
    FOREIGN KEY (id_pizza) REFERENCES PIZZES(id),
    FOREIGN KEY (id_massa) REFERENCES MASSES(id)
);

CREATE TABLE COMANDES_PIZZES (
    id_comandes INT NOT NULL,
    id_pizza INT NOT NULL,
    PRIMARY KEY (id_comandes, id_pizza),
    FOREIGN KEY (id_comandes) REFERENCES COMANDES(num_comanda),
    FOREIGN KEY (id_pizza) REFERENCES PIZZES(id)
);

CREATE TABLE INGREDIENTS_AL_LERGOGENS (
    id_ingredient INT NOT NULL,
    id_alergogen INT NOT NULL,
    PRIMARY KEY (id_ingredient, id_alergogen),
    FOREIGN KEY (id_ingredient) REFERENCES INGREDIENTS(id),
    FOREIGN KEY (id_alergogen) REFERENCES AL_LERGOGENS(id)
);

CREATE TABLE PIZZES_INGREDIENTS (
    id_pizza INT NOT NULL,
    id_ingredient INT NOT NULL,
    grams_per_ingredient DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (id_pizza, id_ingredient),
    FOREIGN KEY (id_pizza) REFERENCES PIZZES(id),
    FOREIGN KEY (id_ingredient) REFERENCES INGREDIENTS(id)
);
