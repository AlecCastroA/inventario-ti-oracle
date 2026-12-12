-- Diseño de los Packages PL/SQL (especificación; propuesta de migración, no ejecutado)

CREATE OR REPLACE PACKAGE pkg_inventario AS
  -- Códigos de error personalizados (RAISE_APPLICATION_ERROR)
  c_err_no_encontrado   CONSTANT PLS_INTEGER := -20001;
  c_err_serie_duplicada CONSTANT PLS_INTEGER := -20002;
  c_err_estado_invalido CONSTANT PLS_INTEGER := -20003;
  c_err_parametro       CONSTANT PLS_INTEGER := -20004;

  -- Devuelve 1 si la serie ya existe (sin distinguir mayúsculas), 0 si no
  FUNCTION existe_serie(p_numero_serie IN VARCHAR2) RETURN NUMBER;

  -- Valida, inserta el equipo y su evento de historial en una sola transacción
  -- (SAVEPOINT, COMMIT y ROLLBACK ante fallos)
  PROCEDURE registrar_equipo(
    p_tipo         IN  VARCHAR2,
    p_marca_modelo IN  VARCHAR2,
    p_numero_serie IN  VARCHAR2,
    p_id           OUT NUMBER
  );

  -- Bloquea la fila (SELECT ... FOR UPDATE), exige estado 'disponible' y asigna
  PROCEDURE asignar_equipo(p_id IN NUMBER, p_usuario IN VARCHAR2);

  -- Bloquea la fila, exige que no esté dado de baja y lo da de baja
  PROCEDURE dar_de_baja(p_id IN NUMBER);
END pkg_inventario;
/

CREATE OR REPLACE PACKAGE pkg_carga_masiva AS
  -- Inserta p_cantidad equipos con BULK COLLECT y FORALL, devuelve la cantidad insertada
  PROCEDURE carga_masiva(
    p_cantidad   IN  NUMBER,
    p_prefijo    IN  VARCHAR2,
    p_insertados OUT NUMBER
  );

  -- Consulta paginada con filtro opcional por estado
  FUNCTION listar_paginado(
    p_pagina IN NUMBER,
    p_tamano IN NUMBER,
    p_estado IN VARCHAR2 DEFAULT NULL
  ) RETURN SYS_REFCURSOR;
END pkg_carga_masiva;
/