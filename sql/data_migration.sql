--TABLA EDITORIAL




-- Insercion editorial 1    
INSERT INTO 
    --Columnas nueva tabla 
edicion (isbn, lengua_principal, otras_lenguas, editorial, extension,
serie, deposito_legal, lugar_publicacion, dimensiones,
otras_caracteristicas_fisicas, material_anejo, notas,
id_biblioteca_nacional, url_edicion) 
    --Columnas tabla obsoleta
SELECT DISTINCT 
ISBN, MAIN_LANGUAGE, OTHER_LANGUAGES, EDITION,EXTENSION,
SERIES, COPYRIGHT, PUB_PLACE, DIMENSIONS, PHYSICAL_FEATURES, 
ATTACHED_MATERIALS, NOTES, NATIONAL_LIB_ID, URL 
    --Tabla obsoleta:acervus
FROM fsdb.acervus;



-- Insercion editorial 2    
INSERT INTO 
    --Columnas nueva tabla 
edicion (isbn, lengua_principal, otras_lenguas, editorial, extension,
serie, deposito_legal, lugar_publicacion, dimensiones,
otras_caracteristicas_fisicas, material_anejo, notas,
id_biblioteca_nacional, url_edicion) 
    --Columnas tabla obsoleta
SELECT DISTINCT 
ISBN, MAIN_LANGUAGE, OTHER_LANGUAGES, EDITION, EXTENSION,
'serie', COPYRIGHT, PUB_PLACE, DIMENSIONS, PHYSICAL_FEATURES, 
ATTACHED_MATERIALS, NOTES, NATIONAL_LIB_ID, URL 
    --Tabla obsoleta:acervus
FROM fsdb.acervus;



-- Insercion editorial 3    
INSERT INTO 
    --Columnas nueva tabla 
edicion (isbn, lengua_principal, otras_lenguas, editorial, extension,
serie, deposito_legal, lugar_publicacion, dimensiones,
otras_caracteristicas_fisicas, material_anejo, notas,
id_biblioteca_nacional, url_edicion) 
    --Columnas tabla obsoleta
SELECT DISTINCT 
ISBN, MAIN_LANGUAGE, OTHER_LANGUAGES, EDITION, EXTENSION,
'serie', COPYRIGHT, PUB_PLACE, DIMENSIONS, PHYSICAL_FEATURES, 
ATTACHED_MATERIALS, NOTES, 555, URL 
    --Tabla obsoleta:acervus
FROM fsdb.acervus;



-- Insercion editorial 4    
INSERT INTO 
    --Columnas nueva tabla 
edicion (isbn, lengua_principal, otras_lenguas, editorial, extension,
serie, deposito_legal, lugar_publicacion, dimensiones,
otras_caracteristicas_fisicas, material_anejo, notas,
id_biblioteca_nacional, url_edicion) 
    --Columnas tabla obsoleta
SELECT DISTINCT 
ISBN, 'español', OTHER_LANGUAGES,'editorial', 'extension',
'serie', 'copyright','ciudad_publiacacion' , 'dim', PHYSICAL_FEATURES, 
ATTACHED_MATERIALS, NOTES, 555, 'url web'
    --Tabla obsoleta:acervus
FROM fsdb.acervus;





--TABLA LIBRO



-- Insercion libro 1    
INSERT INTO 
    --Columnas nueva tabla 
libro (titulo, primer_autor, lengua, fecha_publicacion,
 titulo_alternativo, tema, nota_contenido, premios,
autores_secundarios, menciones, isbn) 
    --Columnas tabla obsoleta
SELECT DISTINCT 
TITLE, MAIN_AUTHOR, 'español', PUB_DATE, ALT_TITLE, TOPIC, CONTENT_NOTES,
AWARDS, OTHER_AUTHORS, MENTION_AUTHORS, ISBN
    --Tabla obsoleta:acervus
FROM fsdb.acervus;



-- Insercion libro 2    
INSERT INTO 
    --Columnas nueva tabla 
libro (titulo, primer_autor, lengua, fecha_publicacion,
 titulo_alternativo, tema, nota_contenido, premios,
autores_secundarios, menciones, isbn) 
    --Columnas tabla obsoleta
SELECT DISTINCT 
TITLE, MAIN_AUTHOR, 'español', TO_DATE('26-02-2024', 'DD-MM-YYYY'), 
ALT_TITLE,'tema' , CONTENT_NOTES,
AWARDS, OTHER_AUTHORS, MENTION_AUTHORS, ISBN
    --Tabla obsoleta:acervus
FROM fsdb.acervus;




-- Insercion libro 3   
INSERT INTO 
    --Columnas nueva tabla 
libro (titulo, primer_autor, lengua, fecha_publicacion,
 titulo_alternativo, tema, nota_contenido, premios,
autores_secundarios, menciones, isbn) 
    --Columnas tabla obsoleta
SELECT DISTINCT 
TITLE, MAIN_AUTHOR, 'español', TO_DATE('26-02-2024', 'DD-MM-YYYY'), 
ALT_TITLE,'tema' , CONTENT_NOTES, NULL, 
OTHER_AUTHORS, MENTION_AUTHORS, ISBN
    --Tabla obsoleta:acervus
FROM fsdb.acervus;



--TABLA EJEMPLAR



-- Insercion ejemplar 1  
INSERT INTO 
    --Columnas nueva tabla 
ejemplar (signatura, id_estado_ejemplar,comentarios_bibusero,
fecha_alta, fecha_baja, dado_de_baja,titulo, primer_autor,no_disponible) 
    --Columnas tabla obsoleta
SELECT DISTINCT 
SIGNATURE, 0, NULL, TO_DATE('26-02-2024', 'DD-MM-YYYY'), NULL, 
0, TITLE, MAIN_AUTHOR, 0
    --Tabla obsoleta:acervus
FROM fsdb.acervus;



--TABLA RUTA



-- Insercion ruta 1    
INSERT INTO 
    --Columnas nueva tabla 
ruta (id_ruta, fecha_ruta) 
    --Columnas tabla obsoleta
SELECT DISTINCT
ROUTE_ID, STOPDATE 
    --Tabla obsoleta:busstops
FROM fsdb.busstops;



-- Insercion ruta 2   
INSERT INTO 
    --Columnas nueva tabla 
ruta (id_ruta, fecha_ruta) 
    --Columnas tabla obsoleta
SELECT DISTINCT
0,TO_DATE('26-02-2024', 'DD-MM-YYYY')
    --Tabla obsoleta:busstops
FROM fsdb.busstops;




---TABLA ESTADO_BUS


--Inserción estado bus 1
INSERT INTO estado_bus (id_estado_bus, descripcion_estado_bus)  
VALUES (0, 'ruta asignada');




--TABLA BIBUS



-- Insercion bibus 1    
INSERT INTO 
    --Columnas nueva tabla 
bibus (matricula, id_estado_bus, id_ruta) 
    --Columnas tabla obsoleta
SELECT DISTINCT
PLATE, 0, 0
    --Tabla obsoleta:busstops
FROM fsdb.busstops;




---TABLA ESTADO_BIBUSERO


--Inserción estado bibusero 1
INSERT INTO estado_bibusero (id_estado_bibusero, descripcion_estado_bibusero)  
VALUES (0, 'disponible');



 
--TABLA ESTADO BIBUSERO



-- Insercion bibusero 1    
INSERT INTO 
    --Columnas nueva tabla 
bibusero (nombre_bibusero, apellido_bibusero,pasaporte_bibusero, 
telefono_bibusero,email_bibusero, fecha_inicio_contrato, 
fecha_fin_contrato, id_estado_bibusero, matricula) 
    --Columnas tabla obsoleta
SELECT DISTINCT
'nombre', 'apellido', LIB_PASSPORT, 654321789, LIB_EMAIL,
TO_DATE('26-02-2024', 'DD-MM-YYYY'), TO_DATE('26-02-2025', 'DD-MM-YYYY'),
0, PLATE
    --Tabla obsoleta:busstops
FROM fsdb.busstops;




--TABLA MUNICIPIO



-- Insercion municipio 1    
INSERT INTO 
    --Columnas nueva tabla 
municipio (nombre_municipio, tiene_biblioteca,poblacion) 
    --Columnas tabla obsoleta
SELECT DISTINCT
TOWN, 1, POPULATION
    --Tabla obsoleta:busstops
FROM fsdb.busstops;



--Tabla usuario


-- Insercion usuario 1    
INSERT INTO 
    --Columnas nueva tabla 
usuario (carnet, nombre_usuario, apellido_usuario, pasaporte_usuario,
fecha_nacimiento, municipio_usuario, direccion_usuario, email_usuario,
telefono_usuario) 
    --Columnas tabla obsoleta
SELECT DISTINCT
USER_ID, NAME, SURNAME1, PASSPORT, TO_DATE('26-02-1999', 'DD-MM-YYYY'),
TOWN, ADDRESS, EMAIL, 654321789
    --Tabla obsoleta:loans
FROM fsdb.loans;



--Tabla prestamo


-- Insercion prestamo 1    
INSERT INTO 
    --Columnas nueva tabla 
prestamo (carnet, signatura, fecha_inicio_prestamo, fecha_fin_prestamo,
fecha_fin_real_prestamo, sancion) 
    --Columnas tabla obsoleta
SELECT DISTINCT
USER_ID, SIGNATURE, DATE_TIME, TO_DATE('26-02-2010', 'DD-MM-YYYY'),
RETURN, 'sancion'
    --Tabla obsoleta:loans
FROM fsdb.loans;



--Tabla comentario


-- Insercion comentario 1    
INSERT INTO 
    --Columnas nueva tabla 
comentario (texto, likes, dislikes, carnet, titulo, primer_autor) 
    --Columnas tabla obsoleta
SELECT DISTINCT
POST, LIKES, DISLIKES, USER_ID, TITLE, MAIN_AUTHOR
    --Tabla obsoleta:loans
FROM fsdb.loans;




















