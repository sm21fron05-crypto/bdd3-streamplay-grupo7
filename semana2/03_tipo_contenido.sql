-- ============================================================
-- 3. helbing - tipo_contenido como tipo principal del catalogo
-- ============================================================
CREATE OR REPLACE TYPE TIPO_CONTENIDO AS OBJECT (
    id        NUMBER,
    titulo    VARCHAR2(150),
    tipo      VARCHAR2(30),
    categoria VARCHAR2(80),
    anio      NUMBER(4),
    episodios TIPO_EPISODIOS_TAB,
 
    CONSTRUCTOR FUNCTION TIPO_CONTENIDO (
        p_id        NUMBER,
        p_titulo    VARCHAR2,
        p_tipo      VARCHAR2,
        p_categoria VARCHAR2,
        p_anio      NUMBER,
        p_episodios TIPO_EPISODIOS_TAB
    ) RETURN SELF AS RESULT,
 
    MEMBER FUNCTION cantidad_episodios RETURN NUMBER
);
/
 
CREATE OR REPLACE TYPE BODY TIPO_CONTENIDO AS
 
    CONSTRUCTOR FUNCTION TIPO_CONTENIDO (
        p_id        NUMBER,
        p_titulo    VARCHAR2,
        p_tipo      VARCHAR2,
        p_categoria VARCHAR2,
        p_anio      NUMBER,
        p_episodios TIPO_EPISODIOS_TAB
    ) RETURN SELF AS RESULT
    IS
        v_tipo VARCHAR2(30);
    BEGIN
        v_tipo := UPPER(TRIM(p_tipo));
 
        IF p_id IS NULL OR p_id <= 0 THEN
            RAISE_APPLICATION_ERROR(-20101, 'El id del contenido debe ser mayor a cero');
        END IF;
 
        IF p_titulo IS NULL OR TRIM(p_titulo) IS NULL THEN
            RAISE_APPLICATION_ERROR(-20102, 'El titulo del contenido no puede estar vacio');
        END IF;
 
        IF v_tipo IS NULL OR v_tipo NOT IN ('PELICULA', 'SERIE', 'CURSO', 'DOCUMENTAL') THEN
            RAISE_APPLICATION_ERROR(-20103, 'El tipo debe ser PELICULA, SERIE, CURSO o DOCUMENTAL');
        END IF;
 
        IF p_anio IS NULL OR p_anio < 1900 OR p_anio > EXTRACT(YEAR FROM SYSDATE) + 1 THEN
            RAISE_APPLICATION_ERROR(-20104, 'El anio del contenido no es valido');
        END IF;
 
        SELF.id        := p_id;
        SELF.titulo    := INITCAP(TRIM(p_titulo));
        SELF.tipo      := v_tipo;
        SELF.categoria := INITCAP(TRIM(p_categoria));
        SELF.anio      := p_anio;
 
        IF p_episodios IS NULL THEN
            SELF.episodios := TIPO_EPISODIOS_TAB();
        ELSE
            SELF.episodios := p_episodios;
        END IF;
 
        RETURN;
    END;
 
    MEMBER FUNCTION cantidad_episodios RETURN NUMBER IS
    BEGIN
        IF SELF.episodios IS NULL THEN
            RETURN 0;
        ELSE
            RETURN SELF.episodios.COUNT;
        END IF;
    END;
 
END;
/
