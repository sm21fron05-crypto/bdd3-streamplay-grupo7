-- ============================================================
-- 0. limpieza para poder ejecutar el script varias veces
-- ============================================================
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE TABLA_LICENCIAS PURGE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
 
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE TABLA_CONTENIDOS PURGE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
 
BEGIN
    EXECUTE IMMEDIATE 'DROP TYPE TIPO_LICENCIA FORCE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/
 
BEGIN
    EXECUTE IMMEDIATE 'DROP TYPE TIPO_CONTENIDO FORCE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/
 
BEGIN
    EXECUTE IMMEDIATE 'DROP TYPE TIPO_EPISODIOS_TAB FORCE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/
 
BEGIN
    EXECUTE IMMEDIATE 'DROP TYPE TIPO_EPISODIO FORCE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/
 
