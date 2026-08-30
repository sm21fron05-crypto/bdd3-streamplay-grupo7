-- ============================================================
-- 9. prueba de validacion del constructor
-- ============================================================
BEGIN
    INSERT INTO TABLA_CONTENIDOS VALUES (
        TIPO_CONTENIDO(
            99,
            'contenido de prueba invalido',
            'VIDEOCLIP',
            'musica',
            2024,
            TIPO_EPISODIOS_TAB()
        )
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('validacion ejecutada: ' || SQLERRM);
END;
/
