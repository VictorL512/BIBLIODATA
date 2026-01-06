DROP DATABASE IF EXISTS biblioteca;
CREATE DATABASE biblioteca;
USE biblioteca;

CREATE TABLE EDITORIAL (
    id_editorial INT PRIMARY KEY,
    nombre VARCHAR(25) NOT NULL,
    email VARCHAR(50)
);

CREATE TABLE AUTOR (
    id_autor INT PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    apellido VARCHAR(20) NOT NULL,
    nacionalidad VARCHAR(20)
);

CREATE TABLE CATEGORIA (
    id_categoria INT PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL
);

CREATE TABLE USUARIO (
    id_usuario INT PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(50)
);

CREATE TABLE LIBRO (
    id_libro INT PRIMARY KEY,
    titulo VARCHAR(50) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    año_publicacion INT,
    id_editorial INT,
    CONSTRAINT fk_libro_editorial FOREIGN KEY (id_editorial) REFERENCES EDITORIAL(id_editorial)
);

-- 3. Tablas de relación Muchos a Muchos (M:N)
CREATE TABLE LIBRO_AUTOR (
    id_libro INT,
    id_autor INT,
    PRIMARY KEY (id_libro, id_autor),
    FOREIGN KEY (id_libro) REFERENCES LIBRO(id_libro),
    FOREIGN KEY (id_autor) REFERENCES AUTOR(id_autor)
);

CREATE TABLE LIBRO_CATEGORIA (
    id_libro INT,
    id_categoria INT,
    PRIMARY KEY (id_libro, id_categoria),
    FOREIGN KEY (id_libro) REFERENCES LIBRO(id_libro),
    FOREIGN KEY (id_categoria) REFERENCES CATEGORIA(id_categoria)
);

CREATE TABLE EJEMPLAR (
    id_ejemplar INT PRIMARY KEY,
    id_libro INT,
    estado_fisico VARCHAR(50) DEFAULT 'Disponible',
    CONSTRAINT fk_ejemplar_libro FOREIGN KEY (id_libro) REFERENCES LIBRO(id_libro)
);

CREATE TABLE PRESTAMO (
    id_prestamo INT PRIMARY KEY,
    id_usuario INT,
    id_ejemplar INT,
    fecha_salida DATE NOT NULL,
    fecha_entrega DATE NOT NULL,
    fecha_entrega_real DATE,
    CONSTRAINT fk_prestamo_usuario FOREIGN KEY (id_usuario) REFERENCES USUARIO(id_usuario),
    CONSTRAINT fk_prestamo_ejemplar FOREIGN KEY (id_ejemplar) REFERENCES EJEMPLAR(id_ejemplar)
);

CREATE TABLE MULTA (
    id_monto INT PRIMARY KEY,
    id_prestamo INT,
    monto DECIMAL(10, 2) NOT NULL,
    estado VARCHAR(20) DEFAULT 'Pendiente',
    CONSTRAINT fk_multa_prestamo FOREIGN KEY (id_prestamo) REFERENCES PRESTAMO(id_prestamo)
);