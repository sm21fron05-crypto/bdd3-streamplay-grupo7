-- ============================================================
-- 4. tabla_contenidos como tabla de objetos
-- ============================================================
CREATE TABLE TABLA_CONTENIDOS OF TIPO_CONTENIDO
    NESTED TABLE episodios STORE AS TABLA_CONTENIDOS_EPISODIOS;
 
ALTER TABLE TABLA_CONTENIDOS
ADD CONSTRAINT PK_TABLA_CONTENIDOS PRIMARY KEY (id);
