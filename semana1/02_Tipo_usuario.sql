-- ============================================================
-- 2. TIPO_USUARIO (objeto principal) - Helbing
-- ============================================================
CREATE OR REPLACE TYPE TIPO_USUARIO AS OBJECT (
    id_usuario  NUMBER,
    nombre      VARCHAR2(100),
    email       VARCHAR2(100),
    suscripcion TIPO_SUSCRIPCION,

    CONSTRUCTOR FUNCTION TIPO_USUARIO (
        nombre      VARCHAR2,
        email       VARCHAR2,
        suscripcion TIPO_SUSCRIPCION
    ) RETURN SELF AS RESULT,

    MEMBER FUNCTION esta_vigente RETURN VARCHAR2
);
/

CREATE OR REPLACE TYPE BODY TIPO_USUARIO AS

    CONSTRUCTOR FUNCTION TIPO_USUARIO (
        nombre      VARCHAR2,
        email       VARCHAR2,
        suscripcion TIPO_SUSCRIPCION
    ) RETURN SELF AS RESULT IS
    BEGIN
        IF nombre IS NULL THEN
            RAISE_APPLICATION_ERROR(-20001, 'El nombre no puede estar vacio');
        END IF;
        IF email IS NULL OR INSTR(email, '@') = 0 THEN
            RAISE_APPLICATION_ERROR(-20002, 'El correo no tiene formato valido');
        END IF;
        IF suscripcion IS NULL THEN
            RAISE_APPLICATION_ERROR(-20003, 'El usuario debe tener una suscripcion');
        END IF;

        SELF.id_usuario  := SEQ_USUARIO.NEXTVAL;
        SELF.nombre      := nombre;
        SELF.email       := email;
        SELF.suscripcion := suscripcion;
        RETURN;
    END;

    -- ========================================================
    -- 3. METODO esta_vigente() - Ronny
    -- ========================================================
    MEMBER FUNCTION esta_vigente RETURN VARCHAR2 IS
        v_fecha_fin DATE;
    BEGIN
        v_fecha_fin := ADD_MONTHS(SELF.suscripcion.fecha_inicio, SELF.suscripcion.duracion_meses);

        IF SYSDATE <= v_fecha_fin THEN
            RETURN 'VIGENTE';
        ELSE
            RETURN 'VENCIDA';
        END IF;
    END;

END;
/
