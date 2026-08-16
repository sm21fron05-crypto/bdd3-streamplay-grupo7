CREATE USER streamplay IDENTIFIED BY "streamplay123";
GRANT DB_DEVELOPER_ROLE TO streamplay;
ALTER USER streamplay QUOTA UNLIMITED ON USERS;

-- ============================================================
-- 0. SEQUENCE PARA ID_USUARIO
-- ============================================================
CREATE SEQUENCE SEQ_USUARIO START WITH 1 INCREMENT BY 1;
/
