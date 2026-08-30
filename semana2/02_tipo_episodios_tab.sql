-- ============================================================
-- 2. jorge - coleccion de episodios
-- se usa nested table porque un contenido puede tener una cantidad
-- variable de episodios y asi tambien se pueden consultar con table().
-- ============================================================
CREATE OR REPLACE TYPE TIPO_EPISODIOS_TAB AS TABLE OF TIPO_EPISODIO;
/
