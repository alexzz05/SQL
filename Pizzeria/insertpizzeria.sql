

-- Insereix a la base de dades pizzeria un mínim de cinc registres per a cada taula


-- CLIENTS
INSERT INTO CLIENTS (dni, nom, adreça, telefon) VALUES
('12345678A', 'Joan Garcia', 'Carrer Major, 1', '600123456'),
('23456789B', 'Pedro Lopez', 'Carrer Nou, 23', '600654321'),
('34567890C', 'Raúl Garcia', 'Passeig del Sol, 15', '601223344'),
('45678901D', 'Anna Martinez', 'Avinguda del Mar, 10', '602334455'),
('56789012E', 'Laura Molina', 'Plaça Catalunya, 5', '603445566');

-- COMANDES
INSERT INTO COMANDES (preu_total, data, estat, dni_client) VALUES
(25.50, '2024-12-01 10:30:00', 'en preparació', '12345678A'),
(18.30, '2024-12-02 12:15:00', 'lliurada', '23456789B'),
(30.20, '2024-12-03 08:45:00', 'cancel·lada', '34567890C'),
(22.10, '2024-12-04 14:20:00', 'en preparació', '45678901D'),
(15.00, '2024-12-05 09:00:00', 'lliurada', '56789012E');

-- PIZZES
INSERT INTO PIZZES (nom, preu_base) VALUES
('Margarita', 8.50),
('Pepperoni', 9.20),
('Quatre Formatges', 10.30),
('Hawaiana', 9.50),
('Vegetariana', 8.90);

-- MASSES
INSERT INTO MASSES (nom, preu) VALUES
('Fina', 1.50),
('Gruixuda', 1.80),
('Integral', 2.00),
('Amb herbes', 2.20),
('Sense gluten', 2.50);

-- AL_LERGOGENS
INSERT INTO AL_LERGOGENS (nom, descripcio) VALUES
('Gluten', 'Pot contenir traces de blat'),
('Lactosa', 'Conté derivats làctics'),
('Fruits secs', 'Pot contenir traces d\'ametlles, nous'),
('Ou', 'Conté derivats de l\'ou'),
('Soja', 'Pot contenir derivats de soja');

-- TIPUS_INGREDIENTS
INSERT INTO TIPUS_INGREDIENTS (nom, descripcio) VALUES
('Carn', 'Ingredients d\'origen carni'),
('Vegetal', 'Ingredients d\'origen vegetal'),
('Formatge', 'Diferents tipus de formatge'),
('Salses', 'Ingredients líquids com ketchup, maionesa'),
('Espècies', 'Espècies i herbes aromàtiques');

-- INGREDIENTS
INSERT INTO INGREDIENTS (nom, preu, descripcio, id_tipus) VALUES
('Pernil', 1.20, 'Pernil dolç', 1),
('Champinyons', 0.80, 'Xampinyons frescos', 2),
('Mozzarella', 1.00, 'Formatge mozzarella', 3),
('Tomàquet', 0.70, 'Salsa de tomàquet natural', 4),
('Orenga', 0.30, 'Espècia per donar aroma', 5);

-- PIZZES_MASSES
INSERT INTO PIZZES_MASSES (id_pizza, id_massa) VALUES
(1, 1),
(1, 2),
(2, 1),
(3, 3),
(4, 5);

-- COMANDES_PIZZES
INSERT INTO COMANDES_PIZZES (id_comandes, id_pizza) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

-- INGREDIENTS_AL_LERGOGENS
INSERT INTO INGREDIENTS_AL_LERGOGENS (id_ingredient, id_alergogen) VALUES
(1, 1),
(3, 2),
(4, 1),
(5, 4),
(2, 3);

-- PIZZES_INGREDIENTS
INSERT INTO PIZZES_INGREDIENTS (id_pizza, id_ingredient, grams_per_ingredient) VALUES
(1, 1, 20),
(1, 4, 15),
(2, 3, 25),
(3, 5, 30),
(4, 2, 18);
