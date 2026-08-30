-- ============================================================
-- 8. consultas de prueba
-- ============================================================
PROMPT contenido registrado en el catalogo
SELECT c.id,
       c.titulo,
       c.tipo,
       c.categoria,
       c.anio,
       c.cantidad_episodios() AS cantidad_episodios
FROM TABLA_CONTENIDOS c
ORDER BY c.id;
 
PROMPT episodios guardados dentro de cada contenido
SELECT c.id,
       c.titulo AS contenido,
       e.numero_episodio,
       e.titulo AS episodio,
       e.duracion
FROM TABLA_CONTENIDOS c,
     TABLE(c.episodios) e
ORDER BY c.id, e.numero_episodio;
 
PROMPT licencias con deref para ver el contenido relacionado
SELECT l.id_licencia,
       l.proveedor,
       l.region,
       DEREF(l.contenido_ref).titulo AS contenido,
       DEREF(l.contenido_ref).tipo AS tipo
FROM TABLA_LICENCIAS l
WHERE l.contenido_ref IS NOT DANGLING
ORDER BY l.id_licencia;
