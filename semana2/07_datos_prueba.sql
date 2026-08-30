-- ============================================================
-- 7. datos de prueba - al menos 3 contenidos distintos
-- ============================================================
INSERT INTO TABLA_CONTENIDOS VALUES (
    TIPO_CONTENIDO(
        1,
        'viaje al futuro',
        'PELICULA',
        'ciencia ficcion',
        2024,
        TIPO_EPISODIOS_TAB()
    )
);
 
INSERT INTO TABLA_CONTENIDOS VALUES (
    TIPO_CONTENIDO(
        2,
        'aprende sql oracle',
        'CURSO',
        'tecnologia',
        2025,
        TIPO_EPISODIOS_TAB(
            TIPO_EPISODIO(1, 'introduccion a objetos', 35),
            TIPO_EPISODIO(2, 'tablas anidadas', 42),
            TIPO_EPISODIO(3, 'consultas con table', 38)
        )
    )
);
 
INSERT INTO TABLA_CONTENIDOS VALUES (
    TIPO_CONTENIDO(
        3,
        'misterios del oceano',
        'DOCUMENTAL',
        'naturaleza',
        2023,
        TIPO_EPISODIOS_TAB(
            TIPO_EPISODIO(1, 'el mar profundo', 50),
            TIPO_EPISODIO(2, 'vida bajo presion', 48)
        )
    )
);
 
-- licencias relacionadas mediante ref
-- CORREGIDO: ahora se inserta usando el constructor de TIPO_LICENCIA,
-- porque TABLA_LICENCIAS ya es una tabla de objetos, no una tabla
-- de columnas sueltas.
INSERT INTO TABLA_LICENCIAS
SELECT TIPO_LICENCIA(101, 'Global Studios', 'Bolivia', DATE '2026-01-01', DATE '2026-12-31', 1200.00, REF(c))
FROM TABLA_CONTENIDOS c
WHERE c.id = 1;
 
INSERT INTO TABLA_LICENCIAS
SELECT TIPO_LICENCIA(102, 'EduMedia LATAM', 'Latinoamerica', DATE '2026-02-01', DATE '2027-02-01', 850.00, REF(c))
FROM TABLA_CONTENIDOS c
WHERE c.id = 2;
 
INSERT INTO TABLA_LICENCIAS
SELECT TIPO_LICENCIA(103, 'Ocean Films', 'Bolivia', DATE '2026-03-01', DATE '2026-09-01', 600.00, REF(c))
FROM TABLA_CONTENIDOS c
WHERE c.id = 3;
 
COMMIT;
 
