--Drop de todas las tablas
DROP TABLE comentario;
DROP TABLE reserva;
DROP TABLE prestamo;
DROP TABLE ejemplar;
DROP TABLE bibusero;
DROP TABLE visita;
DROP TABLE bibus;
DROP TABLE ruta;
DROP TABLE usuario;
DROP TABLE libro;
DROP TABLE edicion;
DROP TABLE biblioteca;
DROP TABLE municipio;
DROP TABLE estado_ejemplar;
DROP TABLE estado_bibusero;
DROP TABLE estado_bus;



--Implementacion tabla estado_bus
CREATE TABLE estado_bus  (
    --Campos tabla
    id_estado_bus           NUMBER(1),
    descripcion_estado_bus  VARCHAR2(50) NOT NULL, 
    --Clave primaria
    CONSTRAINT  pk_estado_bus
        PRIMARY KEY(id_estado_bus)
);


--Implementación tabla estado_bibusero
CREATE TABLE estado_bibusero  (
    --Campos tabla
    id_estado_bibusero           NUMBER(1),
    descripcion_estado_bibusero  VARCHAR2(50) NOT NULL, 
    --Clave primaria
    CONSTRAINT  pk_estado_bibusero
        PRIMARY KEY(id_estado_bibusero)
);



--Implementación tabla estado_ejemplar
CREATE TABLE estado_ejemplar  (
    --Campos tabla
    id_estado_ejemplar           NUMBER(1),
    descripcion_estado_ejemplar  VARCHAR2(50) NOT NULL,
    --Clave primaria
    CONSTRAINT  pk_estado_ejemplar
        PRIMARY KEY(id_estado_ejemplar)
);



--Implementación tabla municipio
CREATE TABLE municipio  (
    --Campos tabla
    nombre_municipio    VARCHAR2(50),
    tiene_biblioteca    NUMBER(1) NOT NULL, --1:SI // 0:NO
    poblacion           VARCHAR2(50) NOT NULL,
    --Clave primaria
    CONSTRAINT  pk_municipio
        PRIMARY KEY(nombre_municipio),
    --Clave de validación
    CONSTRAINT ck_tiene_biblioteca CHECK (tiene_biblioteca IN (0,1))
);



--Implementación tabla biblioteca
CREATE TABLE biblioteca  (
    --Campos tabla
    cif                 VARCHAR2(9),
    nombre_biblioteca   VARCHAR2(50)    NOT NULL,
    fecha_fundacion     DATE            NOT NULL,
    direccion           VARCHAR2(200)   NOT NULL,
    email_biblioteca    VARCHAR2(100),
    telefono_biblioteca NUMBER(9)       NOT NULL,
    nombre_municipio    VARCHAR2(50)    NOT NULL, 
    --Clave primaria
    CONSTRAINT  pk_biblioteca
        PRIMARY KEY(cif),
    --Clave foránea
    CONSTRAINT  fk_biblioteca_municipio
        FOREIGN KEY (nombre_municipio)
        REFERENCES  municipio(nombre_municipio)
        --Interrelaciones
        ON DELETE  CASCADE
);



--Implementacion tabla edicion
CREATE TABLE edicion  (
    --Campos tabla
    isbn                            VARCHAR2(25),
    lengua_principal                VARCHAR2(100)   NOT NULL,
    otras_lenguas                   VARCHAR2(200),
    editorial                       VARCHAR2(50)   NOT NULL,
    extension                       VARCHAR2(50)   NOT NULL,
    serie                           VARCHAR2(50)   NOT NULL,
    deposito_legal                  VARCHAR2(100)  NOT NULL,
    lugar_publicacion               VARCHAR2(50)   NOT NULL,
    dimensiones                     VARCHAR2(50)   NOT NULL,
    otras_caracteristicas_fisicas   VARCHAR2(200),
    material_anejo                  VARCHAR2(500),
    notas                           VARCHAR2(500), 
    id_biblioteca_nacional          NUMBER(10)      NOT NULL, 
    url_edicion                     VARCHAR2(200)   NOT NULL,
    --Clave primaria
    CONSTRAINT  pk_edicion
        PRIMARY KEY(isbn)
);



--Implementacion tabla libro
CREATE TABLE libro  (
    --Campos tabla
    titulo              VARCHAR2(200),
    primer_autor        VARCHAR2(150),
    lengua              VARCHAR2(20)  NOT NULL,
    fecha_publicacion   DATE          NOT NULL,
    titulo_alternativo  VARCHAR2(200),
    tema                VARCHAR2(200)  NOT NULL,
    nota_contenido      VARCHAR2(3000),
    premios             NUMBER(3),
    autores_secundarios VARCHAR2(300),
    menciones           VARCHAR2(200),
    isbn                VARCHAR2(25)  NOT NULL, 
    --Clave primaria
    CONSTRAINT  pk_libro
        PRIMARY KEY(titulo, primer_autor),
    --Clave foránea
    CONSTRAINT  fk_libro_edicion
        FOREIGN KEY (isbn)
        REFERENCES  edicion(isbn)
);



--Implementación tabla usuario
CREATE TABLE usuario  (
    --Campos usuario
    carnet                    VARCHAR2(15),
    nombre_usuario            VARCHAR2(100)      NOT NULL,
    apellido_usuario          VARCHAR2(100)      NOT NULL,
    pasaporte_usuario         VARCHAR2(25)       NOT NULL,
    fecha_nacimiento          DATE              NOT NULL,
    municipio_usuario         VARCHAR2(50)      NOT NULL, 
    direccion_usuario         VARCHAR2(200)     NOT NULL,
    email_usuario             VARCHAR2(100)     NOT NULL,
    telefono_usuario          NUMBER(9)         NOT NULL,  
    --Clave primaria
    CONSTRAINT  pk_usuario
        PRIMARY KEY(carnet),
    --Clave de validación
    CONSTRAINT ck_telefono_usuario CHECK (telefono_usuario BETWEEN 600000000 AND 999999999),
    --Clave foránea
    CONSTRAINT  fk_usuario_municipio
        FOREIGN KEY (municipio_usuario)
        REFERENCES  municipio(nombre_municipio)
);



--Implementación tabla ruta
CREATE TABLE ruta  (
    --Campos tabla
    id_ruta    NUMBER(3),
    fecha_ruta DATE NOT NULL,     
    --Clave primaria  
    CONSTRAINT  pk_ruta
        PRIMARY KEY(id_ruta)
);



--Implementacion tabla bibus
CREATE TABLE bibus  (
    --Campos tabla
    matricula       VARCHAR2(10),
    id_estado_bus   NUMBER(1) NOT NULL,
    id_ruta         NUMBER(3) NOT NULL,
    --Clave primaria
    CONSTRAINT  pk_bibus
        PRIMARY KEY(matricula),
    --Clave foranea
    CONSTRAINT  fk_bibus_estado_bus
        FOREIGN KEY (id_estado_bus)
        REFERENCES  estado_bus(id_estado_bus),
    --Clave foranea
    CONSTRAINT  fk_bibus_ruta
        FOREIGN KEY (id_ruta)
        REFERENCES  ruta(id_ruta)
);



--Implementacion tabla visita
CREATE TABLE visita  (
    --Campos tabla
    fecha_visita                DATE,
    matricula                   VARCHAR2(10)    NOT NULL,
    nombre_municipio            VARCHAR2(50), 
    --Clave primaria
    CONSTRAINT  pk_visita
        PRIMARY KEY(fecha_visita, nombre_municipio),
    --Clave foranea
    CONSTRAINT  fk_visita_bibus
        FOREIGN KEY (matricula)
        REFERENCES  bibus(matricula),
    --Clave foranea
    CONSTRAINT  fk_visista_municipio
        FOREIGN KEY (nombre_municipio)
        REFERENCES  municipio(nombre_municipio)   
);



--Implementacion tabla bibusero
CREATE TABLE bibusero  (
    --Campos tabla
    nombre_bibusero         VARCHAR2(20) NOT NULL,
    apellido_bibusero       VARCHAR2(20) NOT NULL,
    pasaporte_bibusero      VARCHAR2(25),
    telefono_bibusero       NUMBER(9)    NOT NULL,
    email_bibusero          VARCHAR2(100) NOT NULL,
    fecha_inicio_contrato   DATE         NOT NULL,
    fecha_fin_contrato      DATE,
    id_estado_bibusero      NUMBER(1)    NOT NULL,
    matricula               VARCHAR2(10) NOT NULL, 
    --Clave primaria
    CONSTRAINT  pk_bibusero
        PRIMARY KEY(pasaporte_bibusero),
    --Clave de verificación
    CONSTRAINT ck_telefono_bibusero CHECK (telefono_bibusero BETWEEN 600000000 AND 999999999),
    --Clave de verificación
    CONSTRAINT ck_fecha_contrato CHECK (fecha_fin_contrato >= fecha_inicio_contrato),
    --Clave foranea
    CONSTRAINT  fk_bibusero_estado_bibusero
        FOREIGN KEY (id_estado_bibusero)
        REFERENCES  estado_bibusero(id_estado_bibusero),
    --Clave foranea
    CONSTRAINT  fk_bibusero_bibus
        FOREIGN KEY (matricula)
        REFERENCES  bibus(matricula)
);



--Implementacion tabla ejemplar
CREATE TABLE ejemplar  (
    --Campos tabla
    signatura                 VARCHAR2(25),
    id_estado_ejemplar        NUMBER(1)      NOT NULL,
    comentarios_bibusero      VARCHAR2(500),
    fecha_alta                DATE           NOT NULL,
    fecha_baja                DATE,
    dado_de_baja              NUMBER(1)      NOT NULL,  --1:SI // 0:NO
    titulo                    VARCHAR2(200)  NOT NULL,
    primer_autor              VARCHAR2(150)   NOT NULL,
    no_disponible             NUMBER(1)      NOT NULL,  --1:SI // 0:NO
    --Clave primaria 
    CONSTRAINT  pk_ejemplar
        PRIMARY KEY(signatura),
    --Clave de verificacion
    CONSTRAINT ck_dado_de_baja CHECK (dado_de_baja IN (0,1)),
    --Clave de verificacion
    CONSTRAINT ck_no_disponible CHECK (no_disponible IN (0,1)),
    --Clave de verificacion
    CONSTRAINT ck_fecha_baja CHECK ((dado_de_baja = 1 AND fecha_baja IS NOT NULL) OR (dado_de_baja = 0 AND fecha_baja IS NULL)),
    --Clave foranea
    CONSTRAINT  fk_ejemplar_estado_ejemplar
        FOREIGN KEY (id_estado_ejemplar)
        REFERENCES  estado_ejemplar(id_estado_ejemplar),
    --Clave foranea
    CONSTRAINT  fk_ejemplar_libro
        FOREIGN KEY (titulo, primer_autor)
        REFERENCES  libro(titulo, primer_autor)
        --Interrelaciones
        ON DELETE   CASCADE
);



--Implementacion tabla prestamo
CREATE TABLE prestamo  (
    --Campos tabla
    carnet                      VARCHAR2(15),
    signatura                   VARCHAR2(25),
    fecha_inicio_prestamo       DATE            NOT NULL,
    fecha_fin_prestamo          DATE            NOT NULL,
    fecha_fin_real_prestamo     DATE            NOT NULL,
    sancion                     VARCHAR2(200),  
    --Clave primaria
    CONSTRAINT  pk_prestamo
        PRIMARY KEY(carnet,signatura),
    --Clave de verificacion
    CONSTRAINT ck_fecha_fin_prestamo CHECK (fecha_fin_prestamo >= fecha_inicio_prestamo),
    --Clave de verificacion
    CONSTRAINT ck_fecha_real_prestamo CHECK (fecha_fin_real_prestamo >= fecha_inicio_prestamo),
    --Clave foranea
    CONSTRAINT  fk_prestamo_usuario
        FOREIGN KEY (carnet)
        REFERENCES  usuario(carnet)
        --Interrelaciones
        ON DELETE   CASCADE,
    --Clave foranea
    CONSTRAINT  fk_prestamo_ejemplar
        FOREIGN KEY (signatura)
        REFERENCES  ejemplar(signatura)   
);



--Implementacion tabla reserva
CREATE TABLE reserva  (
    --Campos tabla
    carnet                      VARCHAR2(15),
    signatura                   VARCHAR2(25),
    fecha_visita                DATE        NOT NULL,
    nombre_municipio            VARCHAR2(50) NOT NULL,
    --Clave primaria
    CONSTRAINT  pk_reserva
        PRIMARY KEY(carnet,signatura),
    --Clave foranea
    CONSTRAINT  fk_reserva_usuario
        FOREIGN KEY (carnet)
        REFERENCES  usuario(carnet)
        --Interrelaciones
        ON DELETE   CASCADE,
    --Clave foranea
    CONSTRAINT  fk_reserva_ejemplar
        FOREIGN KEY (signatura)
        REFERENCES  ejemplar(signatura)
        --Interrelaciones
        ON DELETE   CASCADE,   
    --Clave foranea
    CONSTRAINT  fk_reserva_visita
        FOREIGN KEY (fecha_visita,nombre_municipio)
        REFERENCES  visita(fecha_visita,nombre_municipio)
        --Interrelaciones
        ON DELETE   CASCADE,
    --Clave foranea
    CONSTRAINT  fk_reserva_municipio
        FOREIGN KEY (nombre_municipio)
        REFERENCES  municipio(nombre_municipio)    
);



--Implementacion tabla comentario
CREATE TABLE comentario  (
    --Campos tabla
    texto                    VARCHAR2(3000)  NOT NULL, 
    likes                    NUMBER(8)      NOT NULL,
    dislikes                 NUMBER(8)      NOT NULL,
    carnet                   VARCHAR2(15),
    titulo                   VARCHAR2(200),
    primer_autor             VARCHAR2(150),
    --Claves primarias
    CONSTRAINT  pk_comentario
        PRIMARY KEY(carnet, titulo, primer_autor),
    --Clave de verificacion
    CONSTRAINT ck_likes CHECK (likes >= 0),
    --Clave de verificacion
    CONSTRAINT ck_dislikes CHECK (dislikes >= 0),
    --Clave foranea
    CONSTRAINT  fk_comentario_usuario
        FOREIGN KEY (carnet)
        REFERENCES  usuario(carnet)
        --Interrelaciones
        ON DELETE   CASCADE,
    --Clave foranea
    CONSTRAINT  fk_comentario_libro
        FOREIGN KEY (titulo, primer_autor)
        REFERENCES  libro(titulo, primer_autor)
        --Interrelaciones
        ON DELETE   CASCADE 
);