


-- --------------------- CREATE --------------------- -- 


CREATE TABLE PLANETES (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE NAUS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    capacitat INT NOT NULL
);


CREATE TABLE TRIPULANTS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    càrrec VARCHAR(100) NOT NULL
);


-- --------------------- INSERT --------------------- -- 


INSERT INTO PLANETES (id, nom)
VALUES (1, 'Tierra'), (2, 'Marte'), (3, 'Saturno');


INSERT INTO NAUS (id, nom, capacitat)
VALUES (1, 'Golden Fly', 500), (2, 'Falcon', 6), (3, 'Discovery One', 100);


INSERT INTO TRIPULANTS (id, nom, càrrec) 
VALUES (1, 'Juan', 'Capitan'), (2, 'Alex', 'Piloto'), (3, 'David', 'Comandante');

