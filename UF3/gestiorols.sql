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

