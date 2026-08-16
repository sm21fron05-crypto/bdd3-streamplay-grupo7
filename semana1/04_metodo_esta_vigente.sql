-- ============================================================
-- 5. PRUEBA
-- ============================================================
SET SERVEROUTPUT ON;
DECLARE
  v_usuario TIPO_USUARIO;
BEGIN
  v_usuario := TIPO_USUARIO('Russell','russell@streamplay.com',
                 TIPO_SUSCRIPCION('PREMIUM', SYSDATE, 12, 4, 99.90));
  DBMS_OUTPUT.PUT_LINE('ID: ' || v_usuario.id_usuario ||
                        ' Nombre: ' || v_usuario.nombre ||
                        ' Plan: ' || v_usuario.suscripcion.plan ||
                        ' Estado: ' || v_usuario.esta_vigente());
END;
/
