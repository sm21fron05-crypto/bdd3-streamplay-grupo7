CREATE OR REPLACE TYPE TIPO_SUSCRIPCION AS OBJECT (
    plan               VARCHAR2(20),
    fecha_inicio       DATE,
    duracion_meses     NUMBER,
    cantidad_servicios NUMBER,
    precio             NUMBER(10,2)
);
/

CREATE OR REPLACE TYPE TIPO_SUSCRIPCION AS OBJECT (
    plan               VARCHAR2(20),
    fecha_inicio       DATE,
    duracion_meses     NUMBER,
    cantidad_servicios NUMBER,
    precio             NUMBER(10,2),

    CONSTRUCTOR FUNCTION TIPO_SUSCRIPCION (
        p_plan               VARCHAR2,
        p_fecha_inicio       DATE,
        p_duracion_meses     NUMBER,
        p_cantidad_servicios NUMBER,
        p_precio             NUMBER
    ) RETURN SELF AS RESULT
);
/

CREATE OR REPLACE TYPE BODY TIPO_SUSCRIPCION AS

    CONSTRUCTOR FUNCTION TIPO_SUSCRIPCION (
        p_plan               VARCHAR2,
        p_fecha_inicio       DATE,
        p_duracion_meses     NUMBER,
        p_cantidad_servicios NUMBER,
        p_precio             NUMBER
    ) RETURN SELF AS RESULT
    IS
        v_plan VARCHAR2(20);
    BEGIN
        
        v_plan := UPPER(TRIM(p_plan));

       
        IF p_fecha_inicio IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20001,
                'La fecha de inicio no puede ser nula'
            );
        ELSIF p_fecha_inicio > SYSDATE THEN
            RAISE_APPLICATION_ERROR(
                -20002,
                'La fecha de inicio no puede ser futura'
            );
        END IF;

       
        IF p_duracion_meses IS NULL OR p_duracion_meses <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20003,
                'La duración en meses debe ser mayor que cero'
            );
        END IF;

        -- Validación de cantidad de servicios
        IF p_cantidad_servicios IS NULL OR p_cantidad_servicios < 0 THEN
            RAISE_APPLICATION_ERROR(
                -20004,
                'La cantidad de servicios debe ser mayor o igual que cero'
            );
        END IF;

        -- Validación de precio
        IF p_precio IS NULL OR p_precio < 0 THEN
            RAISE_APPLICATION_ERROR(
                -20005,
                'El precio debe ser mayor o igual que cero'
            );
        END IF;

       
        IF v_plan IS NULL
           OR v_plan NOT IN ('BASICO', 'ESTANDAR', 'PREMIUM') THEN
            RAISE_APPLICATION_ERROR(
                -20006,
                'El plan debe ser BASICO, ESTANDAR o PREMIUM'
            );
        END IF;

      
        SELF.plan               := v_plan;
        SELF.fecha_inicio       := p_fecha_inicio;
        SELF.duracion_meses     := p_duracion_meses;
        SELF.cantidad_servicios := p_cantidad_servicios;
        SELF.precio             := p_precio;

        RETURN;
    END;

END;
/
