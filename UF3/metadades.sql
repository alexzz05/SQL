

/*
    11) Amb les taules mysql.user i mysql.tables_priv crea una consulta per a que et retorni els privilegis
    dels usuaris sobre les taules de la BD galaxia que tens dins SGBD.
*/


SELECT user, host, db table_name, table_priv FROM tables_priv WHERE db ='galaxia';


/*
    12) Consulta a information_schema el nombre de files que té cada taula de la base de dades galaxia.
*/

SELECT TABLE_NAME, TABLE_ROWS FROM information_schema.tables WHERE TABLE_SCHEMA = 'galaxia';


/*
    13) Consulta a information_schema les columnes de la taula tripulants de la base de dades galaxia.
*/

SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE FROM information_schema.columns WHERE TABLE_SCHEMA = 'galaxia';

