CREATE OR REPLACE TYPE TIPO_SUSCRIPCION AS OBJECT (
    plan               VARCHAR2(20),
    fecha_inicio       DATE,
    duracion_meses     NUMBER,
    cantidad_servicios NUMBER,
    precio             NUMBER(10,2)
);
/
-- ============================================================
-- 0. SEQUENCE PARA ID_USUARIO
-- ============================================================
CREATE SEQUENCE SEQ_USUARIO START WITH 1 INCREMENT BY 1;
/
