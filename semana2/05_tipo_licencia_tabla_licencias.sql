-- ============================================================
-- 5. ronny - tipo_licencia y tabla_licencias como tabla de objetos
-- CORREGIDO: la guia (Seccion 5) pide TABLA_LICENCIAS como
-- "tabla de objetos", igual que TABLA_CONTENIDOS. Antes se habia
-- hecho como tabla relacional con una columna REF suelta; ahora
-- sigue el mismo patron CREATE TYPE -> CREATE TABLE ... OF que
-- usamos en TIPO_CONTENIDO y que se vio en el script de clase
-- (TIPO_PEDIDO -> TABLA_PEDIDOS).
-- ============================================================
CREATE OR REPLACE TYPE TIPO_LICENCIA AS OBJECT (
    id_licencia   NUMBER,
    proveedor     VARCHAR2(100),
    region        VARCHAR2(80),
    fecha_inicio  DATE,
    fecha_fin     DATE,
    costo         NUMBER(10,2),
    contenido_ref REF TIPO_CONTENIDO
);
/
 
CREATE TABLE TABLA_LICENCIAS OF TIPO_LICENCIA (
    id_licencia PRIMARY KEY,
    proveedor NOT NULL,
    fecha_inicio NOT NULL,
    fecha_fin NOT NULL,
    CONSTRAINT CK_LICENCIAS_FECHAS CHECK (fecha_fin >= fecha_inicio),
    CONSTRAINT CK_LICENCIAS_COSTO CHECK (costo >= 0),
    SCOPE FOR (contenido_ref) IS TABLA_CONTENIDOS
);
