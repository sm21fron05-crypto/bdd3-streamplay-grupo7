CREATE OR REPLACE TYPE TIPO_SUSCRIPCION AS OBJECT (
    plan               VARCHAR2(20),
    fecha_inicio       DATE,
    duracion_meses     NUMBER,
    cantidad_servicios NUMBER,
    precio             NUMBER(10,2)
);
/
