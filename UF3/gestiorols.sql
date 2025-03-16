-- ------------				                 ------------ --
-- ------------ 1.3 Creació i gestió de rols ------------ --
-- ------------				                 ------------ --


/*
    8) Crea el rol xenomorf amb tots els privilegis sobre les taules planetes i tripulants i el rol metahuma amb tots els privilegis sobre la taula naus.
    Comprova que els rols creats apareixen a la taula mysql.user i comprova els privilegis que hi ha assignats a cada rol amb la comanda SHOW GRANTS.

*/

CREATE ROLE 'xenomorf';

GRANT ALL PRIVILEGES ON galaxia.PLANETES TO 'xenomorf';
GRANT ALL PRIVILEGES ON galaxia.TRIPULANTS TO 'xenomorf';

-- Aplicamos los cambios
FLUSH PRIVILEGES;


CREATE ROLE 'metahuma';

GRANT ALL PRIVILEGES ON galaxia.NAUS TO 'metahuma';

-- Aplicamos los cambios
FLUSH PRIVILEGES;


-- comprobamos que aparecen
SELECT user, host FROM mysql.user WHERE user IN ('xenomorf', 'metahuma');


SHOW GRANTS FOR 'xenomorf';
SHOW GRANTS FOR 'metahuma';

/*
    9) Assigna el rol metahuma com a predeterminat a l’usuari clark. Verifica que pot consultar la taula naus però no les altres
    i comprova el seu rol actual amb SELECT CURRENT_ROLE();

*/


GRANT 'metahuma' TO 'clark'@'localhost';
SET DEFAULT ROLE 'metahuma' TO 'clark'@'localhost';


-- nos conectamos como clark
--mysql -u clark -p

SELECT * FROM NAUS;
SELECT * FROM PLANETES;
SELECT * FROM TRIPULANTS;


SELECT CURRENT_ROLE();


/*
    10) Afegeix el rol xenomorf a l’usuari clark. Connectat amb clark i activa el nou rol a la sessió actual
    i comprova que pot accedir a les taules planetes i tripulants, i el nou rol actual amb SELECT CURRENT_ROLE();
*/


GRANT 'xenomorf' TO 'clark'@'localhost';


-- nos conectamos como clark
--mysql -u clark -p


SELECT CURRENT_ROLE();

SET ROLE ALL;

SELECT CURRENT_ROLE();


SELECT * FROM PLANETES;  
SELECT * FROM TRIPULANTS;  

