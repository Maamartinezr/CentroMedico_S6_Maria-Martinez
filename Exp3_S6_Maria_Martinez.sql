--Modelo DDL SQL para el CASO: Consultorio Médico Municipalidad Santa Gema.

CREATE TABLE REGION ( 
     id_region NUMBER (10)  NOT NULL, 
     nombre    VARCHAR2 (50 CHAR)  NOT NULL 
);

ALTER TABLE REGION ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

CREATE TABLE CIUDAD ( 
     id_ciudad        NUMBER (10)  NOT NULL , 
     nombre           VARCHAR2 (50 CHAR)  NOT NULL , 
     REGION_id_region NUMBER (10) NOT NULL
);

ALTER TABLE CIUDAD ADD CONSTRAINT CIUDAD_PK PRIMARY KEY ( id_ciudad ) ;

ALTER TABLE CIUDAD ADD CONSTRAINT CIUDAD_FK_REGION FOREIGN KEY (REGION_id_region) REFERENCES REGION (id_region);

CREATE TABLE COMUNA 
    ( 
     id_comuna        NUMBER (10)  GENERATED ALWAYS AS IDENTITY START WITH 1101 INCREMENT BY 1 , 
     nombre           VARCHAR2 (50 CHAR)  NOT NULL , 
     CIUDAD_id_ciudad NUMBER (10) NOT NULL
    ) 
; 

ALTER TABLE COMUNA ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna ) ;

ALTER TABLE COMUNA ADD CONSTRAINT COMUNA_FK_CIUDAD FOREIGN KEY (CIUDAD_id_ciudad) REFERENCES CIUDAD (id_ciudad);

CREATE TABLE DOSIS ( 
     id_dosis             NUMBER (10)  NOT NULL , 
     dias_tratamiento     NUMBER (25)  NOT NULL , 
     unidades_medicamento NUMBER (25)  NOT NULL , 
     MEDICAMENTO_codigo   NUMBER (10)  NOT NULL 
);

ALTER TABLE DOSIS ADD CONSTRAINT DOSIS_PK PRIMARY KEY ( id_dosis ) ;

CREATE TABLE MEDICAMENTO ( 
     codigo             NUMBER (10)  UNIQUE , 
     nombre             VARCHAR2 (50)  NOT NULL , 
     via_administracion VARCHAR2 (25)  NOT NULL , 
     stock_disponible   NUMBER (10)  NOT NULL , 
     marca              VARCHAR2 (35) , 
     generico           VARCHAR2 (35) , 
     tipo_medicamento   VARCHAR2 (15)  NOT NULL 
);

ALTER TABLE MEDICAMENTO ADD precio_unitario NUMBER (35) ;

ALTER TABLE MEDICAMENTO ADD CONSTRAINT CHK_PRECIO_UNITARIO CHECK (precio_unitario BETWEEN 1000 AND 2000000);

ALTER TABLE DOSIS ADD CONSTRAINT DOSIS_MEDICAMENTO_FK FOREIGN KEY (MEDICAMENTO_codigo) REFERENCES MEDICAMENTO (codigo);

CREATE TABLE PAGO ( 
     numero_boleta NUMBER (6)  NOT NULL , 
     fecha         DATE  NOT NULL , 
     hora          DATE  NOT NULL , 
     monto_pagado  NUMBER (35)  NOT NULL 
);

ALTER TABLE PAGO ADD CONSTRAINT PAGO_PK PRIMARY KEY ( numero_boleta ) ;

CREATE TABLE EFECTIVO ( 
     numero_boleta NUMBER (6)  NOT NULL , 
     id_efectivo   NUMBER (10)  NOT NULL 
);

ALTER TABLE EFECTIVO ADD CONSTRAINT EFECTIVO_PK PRIMARY KEY ( numero_boleta ) ;

CREATE TABLE TARJETA ( 
     numero_boleta NUMBER (6)  NOT NULL , 
     id_tarjeta    NUMBER (10)  NOT NULL , 
     tipo          VARCHAR2 (15 CHAR)  NOT NULL , 
     nro_cuotas    NUMBER (10)  NOT NULL , 
     marca         VARCHAR2 (20 CHAR) 
);

ALTER TABLE TARJETA ADD CONSTRAINT TARJETA_PK PRIMARY KEY ( numero_boleta ) ;

CREATE TABLE TRANSFERENCIA ( 
     numero_boleta    NUMBER (6)  NOT NULL , 
     id_transferencia NUMBER (10)  NOT NULL , 
     banco            VARCHAR2 (25)  NOT NULL 
);

ALTER TABLE TRANSFERENCIA ADD CONSTRAINT TRANSFERENCIA_PK PRIMARY KEY ( numero_boleta ) ;

ALTER TABLE EFECTIVO ADD CONSTRAINT EFECTIVO_PAGO_FK FOREIGN KEY (numero_boleta) REFERENCES PAGO ( numero_boleta ) ;

ALTER TABLE TARJETA ADD CONSTRAINT TARJETA_PAGO_FK FOREIGN KEY ( numero_boleta ) REFERENCES PAGO ( numero_boleta ) ;

ALTER TABLE TRANSFERENCIA ADD CONSTRAINT TRANSFERENCIA_PAGO_FK FOREIGN KEY ( numero_boleta ) REFERENCES PAGO ( numero_boleta ) ;

CREATE TABLE DIAGNOSTICO ( 
     id_diagnostico NUMBER (10)  NOT NULL , 
     nombre         VARCHAR2 (150 CHAR)  NOT NULL 
);

ALTER TABLE DIAGNOSTICO ADD CONSTRAINT DIAGNOSTICO_PK PRIMARY KEY ( id_diagnostico ) ;

CREATE TABLE DIGITADOR ( 
     id_digitador NUMBER (10)  NOT NULL , 
     nombre       VARCHAR2 (25 CHAR)  NOT NULL , 
     apellido     VARCHAR2 (25 CHAR)  NOT NULL 
);

ALTER TABLE DIGITADOR ADD CONSTRAINT DIGITADOR_PK PRIMARY KEY ( id_digitador ) ;

CREATE TABLE ESPECIALIDAD ( 
     id_especialidad NUMBER (10)  GENERATED ALWAYS AS IDENTITY INCREMENT BY 1 , 
     nombre          VARCHAR2 (80 CHAR)  NOT NULL 
);

ALTER TABLE ESPECIALIDAD ADD CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY ( id_especialidad ) ;

CREATE TABLE MEDICO ( 
     id_medico NUMBER (10)  NOT NULL , 
     nombre    VARCHAR2 (25 CHAR)  NOT NULL , 
     apellido  VARCHAR2 (25 CHAR)  NOT NULL , 
     telefono  NUMBER (9)  UNIQUE
);

ALTER TABLE MEDICO ADD CONSTRAINT MEDICO_PK PRIMARY KEY ( id_medico ) ;

CREATE TABLE PACIENTE ( 
     rut              NUMBER (8)  NOT NULL , 
     dv_paciente      CHAR (1 CHAR)  NOT NULL , 
     nombre           VARCHAR2 (25 CHAR)  NOT NULL , 
     apellido         VARCHAR2 (25)  NOT NULL , 
     telefono         NUMBER (9)  NOT NULL , 
     direccion        VARCHAR2 (100 CHAR)  NOT NULL , 
     COMUNA_id_comuna NUMBER (10) 
);

ALTER TABLE PACIENTE ADD CONSTRAINT PACIENTE_PK PRIMARY KEY ( rut ) ;

ALTER TABLE PACIENTE ADD CONSTRAINT PACIENTE_COMUNA_FK FOREIGN KEY (COMUNA_id_comuna) REFERENCES COMUNA (id_comuna) ;

ALTER TABLE PACIENTE ADD fecha_nacimiento DATE NOT NULL ;


CREATE TABLE RECETA ( 
     id_receta                    NUMBER (10)  UNIQUE , 
     fecha_emision                DATE  NOT NULL , 
     fecha_vencimiento            DATE , 
     observaciones                VARCHAR2 (150 CHAR)  NOT NULL , 
     duracion_tratamiento         NUMBER (10) , 
     PACIENTE_rut                 NUMBER (8)  NOT NULL , 
     MEDICO_id_medico             NUMBER (10)  NOT NULL , 
     ESPECIALIDAD_id_especialidad NUMBER (10)  NOT NULL , 
     DIAGNOSTICO_id_diagnostico   NUMBER (10)  NOT NULL , 
     DIGITADOR_id_digitador       NUMBER (10)  NOT NULL , 
     PAGO_numero_boleta           NUMBER (6)  NOT NULL , 
     MEDICAMENTO_codigo           NUMBER (10)  NOT NULL , 
     magistral                    VARCHAR2 (15 CHAR) , 
     veterinaria                  VARCHAR2 (15 CHAR) , 
     general_                      VARCHAR2 (15 CHAR) , 
     retenida                     VARCHAR2 (15 CHAR) , 
     tipo_receta                  VARCHAR2 (35 CHAR)  NOT NULL 
); 

ALTER TABLE RECETA ADD CONSTRAINT RECETA_DIAGNOSTICO_FK FOREIGN KEY (DIAGNOSTICO_id_diagnostico) REFERENCES DIAGNOSTICO (id_diagnostico) ;

ALTER TABLE RECETA ADD CONSTRAINT RECETA_DIGITADOR_FK FOREIGN KEY (DIGITADOR_id_digitador) REFERENCES DIGITADOR (id_digitador) ;

ALTER TABLE RECETA ADD CONSTRAINT RECETA_ESPECIALIDAD_FK FOREIGN KEY (ESPECIALIDAD_id_especialidad) REFERENCES ESPECIALIDAD (id_especialidad) ;

ALTER TABLE RECETA ADD CONSTRAINT RECETA_MEDICAMENTO_FK FOREIGN KEY (MEDICAMENTO_codigo) REFERENCES MEDICAMENTO (codigo) ;

ALTER TABLE RECETA ADD CONSTRAINT RECETA_MEDICO_FK FOREIGN KEY  (MEDICO_id_medico) REFERENCES MEDICO (id_medico) ;

ALTER TABLE RECETA ADD CONSTRAINT RECETA_PACIENTE_FK FOREIGN KEY (PACIENTE_rut) REFERENCES PACIENTE (rut) ;

ALTER TABLE RECETA ADD CONSTRAINT RECETA_PAGO_FK FOREIGN KEY (PAGO_numero_boleta) REFERENCES PAGO (numero_boleta) ;



