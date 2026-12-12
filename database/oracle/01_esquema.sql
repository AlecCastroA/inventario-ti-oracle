-- Diseño de la capa de datos para Oracle 19c (propuesta de migración, no ejecutado)
CREATE TABLE equipos (
  id           NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  tipo         VARCHAR2(20)  NOT NULL,
  marca_modelo VARCHAR2(100) NOT NULL,
  numero_serie VARCHAR2(50)  NOT NULL,
  estado       VARCHAR2(12)  DEFAULT 'disponible' NOT NULL,
  asignado_a   VARCHAR2(100),
  CONSTRAINT ck_equipos_estado CHECK (estado IN ('disponible', 'asignado', 'baja'))
);

-- Unicidad de la serie sin distinguir mayúsculas
CREATE UNIQUE INDEX uq_equipos_serie ON equipos (UPPER(numero_serie));
-- Índice compuesto para el listado filtrado
CREATE INDEX ix_equipos_tipo_estado ON equipos (tipo, estado);

CREATE TABLE historial_equipos (
  id        NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  equipo_id NUMBER NOT NULL REFERENCES equipos (id),
  accion    VARCHAR2(12) NOT NULL,
  usuario   VARCHAR2(100),
  fecha     TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL
);

CREATE INDEX ix_historial_equipo ON historial_equipos (equipo_id, id);