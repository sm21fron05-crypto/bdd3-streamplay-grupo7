-- ============================================================
-- 10. prueba de is dangling
-- se elimina temporalmente un contenido licenciado para mostrar que
-- la referencia queda colgando. luego se revierte el cambio.
-- ============================================================
SAVEPOINT SP_DANGLING;
 
DELETE FROM TABLA_CONTENIDOS
WHERE id = 3;
 
PROMPT licencias con referencia colgante despues de eliminar temporalmente un contenido
SELECT l.id_licencia,
       l.proveedor
FROM TABLA_LICENCIAS l
WHERE l.contenido_ref IS DANGLING;
 
ROLLBACK TO SP_DANGLING;
 
PROMPT datos restaurados despues de la prueba de is dangling
SELECT COUNT(*) AS total_contenidos
FROM TABLA_CONTENIDOS;
