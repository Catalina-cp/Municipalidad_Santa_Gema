
CREATE TABLE ESPECIALIDAD (
  cod_especialidad NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre VARCHAR2(80) NOT NULL
);

CREATE TABLE COMUNA (
  cod_comuna NUMBER GENERATED ALWAYS AS IDENTITY (START WITH 1101 INCREMENT BY 1) PRIMARY KEY,
  nombre_comuna VARCHAR2(80) NOT NULL
);

CREATE TABLE PACIENTE (
  cod_paciente NUMBER PRIMARY KEY,
  rut_paciente VARCHAR2(12) NOT NULL,
  dv CHAR(1) CHECK (dv IN ('0','1','2','3','4','5','6','7','8','9','K')),
  nombre_paciente VARCHAR2(80) NOT NULL,
  apellido_paciente VARCHAR2(80) NOT NULL,
  edad_paciente NUMBER NOT NULL,
  telefono_paciente VARCHAR2(10),
  direccion VARCHAR2(150),
  ciudad VARCHAR2(60),
  comuna VARCHAR2(50),
  region VARCHAR2(50)
);

CREATE TABLE MEDICO (
  cod_medico NUMBER PRIMARY KEY,
  rut_medico VARCHAR2(12) NOT NULL,
  dv CHAR(1) CHECK (dv IN ('0','1','2','3','4','5','6','7','8','9','K')),
  nombre_medico VARCHAR2(80) NOT NULL,
  apellido_medico VARCHAR2(80) NOT NULL,
  cod_especialidad NUMBER,
  telefono_medico VARCHAR2(10) UNIQUE,
  direccion_medico VARCHAR2(150),
  FOREIGN KEY (cod_especialidad) REFERENCES ESPECIALIDAD(cod_especialidad)
);

CREATE TABLE DIGITADOR (
  cod_digitador NUMBER PRIMARY KEY,
  rut_digitador VARCHAR2(12) NOT NULL,
  dv CHAR(1) CHECK (dv IN ('0','1','2','3','4','5','6','7','8','9','K')),
  nombre_digitador VARCHAR2(80) NOT NULL,
  apellido_digitador VARCHAR2(80) NOT NULL,
  telefono_digitador VARCHAR2(10),
  direccion_digitador VARCHAR2(150)
);

CREATE TABLE DIAGNOSTICO (
  cod_diagnostico NUMBER PRIMARY KEY,
  nombre_diagnostico VARCHAR2(50) NOT NULL
);

CREATE TABLE MEDICAMENTO (
  cod_medicamento NUMBER PRIMARY KEY,
  nombre_medicamento VARCHAR2(80) NOT NULL,
  via_adminitracion VARCHAR2(50) NOT NULL,
  tipo_medicamento VARCHAR2(80),
  descripcion VARCHAR2(200),
  dosis_recomendada VARCHAR2(50),
  stock NUMBER
);

CREATE TABLE RECETA (
  cod_receta NUMBER PRIMARY KEY,
  fecha DATE NOT NULL,
  cantidad NUMBER,
  observaciones VARCHAR2(200),
  duracion_tratamiento VARCHAR2(30),
  tipo_receta VARCHAR2(30) CHECK (tipo_receta IN ('DIGITAL', 'MAGISTRAL', 'RETENIDA', 'GENERAL', 'VETERINARIA')),
  codigo_medicamento NUMBER,
  cod_paciente NUMBER,
  cod_medico NUMBER,
  cod_diagnostico NUMBER,
  cod_digitador NUMBER,
  FOREIGN KEY (codigo_medicamento) REFERENCES MEDICAMENTO(cod_medicamento),
  FOREIGN KEY (cod_paciente) REFERENCES PACIENTE(cod_paciente),
  FOREIGN KEY (cod_medico) REFERENCES MEDICO(cod_medico),
  FOREIGN KEY (cod_diagnostico) REFERENCES DIAGNOSTICO(cod_diagnostico),
  FOREIGN KEY (cod_digitador) REFERENCES DIGITADOR(cod_digitador)
);

CREATE TABLE BANCO (
  cod_banco NUMBER PRIMARY KEY,
  nombre VARCHAR2(50)
);

CREATE TABLE PAGO (
  cod_pago NUMBER PRIMARY KEY,
  fecha DATE NOT NULL,
  monto NUMBER(10,2) CHECK (monto > 0),
  cod_receta NUMBER,
  cod_digitador NUMBER,
  cod_banco NUMBER,
  metodo_pago VARCHAR2(20) CHECK (metodo_pago IN ('EFECTIVO', 'TARJETA', 'TRANSFERENCIA')),
  FOREIGN KEY (cod_receta) REFERENCES RECETA(cod_receta),
  FOREIGN KEY (cod_digitador) REFERENCES DIGITADOR(cod_digitador),
  FOREIGN KEY (cod_banco) REFERENCES BANCO(cod_banco)
);

-- modificaciones --

ALTER TABLE MEDICAMENTO ADD (
  precio_unitario NUMBER(10,2) CHECK (precio_unitario BETWEEN 1000 AND 2000000)
);

ALTER TABLE PACIENTE DROP COLUMN edad_paciente;

ALTER TABLE PACIENTE ADD (
  fecha_nacimiento DATE
);

