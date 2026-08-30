-- ============================================================
-- 1. sergio - tipo_episodio como objeto anidado
-- ============================================================
CREATE OR REPLACE TYPE TIPO_EPISODIO AS OBJECT (
    numero_episodio NUMBER,
    titulo          VARCHAR2(150),
    duracion        NUMBER
);
/
