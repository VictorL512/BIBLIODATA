USE biblioteca;

-- 1. Editoriales
INSERT INTO EDITORIAL VALUES 
(1, 'Planeta', 'contacto@planeta.es'),
(2, 'Penguin Random', 'info@penguin.com'),
(3, 'Alfaguara', 'ventas@alfaguara.mx'),
(4, 'Alianza Editorial', 'alianza@edit.es'),
(5, 'Anagrama', 'anagrama@anag.es'),
(6, 'FCE', 'fce@fce.mx'),
(7, 'Akal', 'akal@akal.com'),
(8, 'Salamandra', 'sala@salamandra.es'),
(9, 'Tusquets', 'tus@tusquets.mx'),
(10, 'Siglo XXI', 'siglo@sigloxxi.ar');

-- 2. Autores
INSERT INTO AUTOR VALUES 
(1, 'Stephen', 'King', 'USA'),
(2, 'Gabriel', 'García Márquez', 'Colombia'),
(3, 'Juan', 'Rulfo', 'México'),
(4, 'George', 'Orwell', 'Reino Unido'),
(5, 'Julio', 'Cortázar', 'Argentina'),
(6, 'Jorge Luis', 'Borges', 'Argentina'),
(7, 'J.K.', 'Rowling', 'Reino Unido'),
(8, 'Mario', 'Vargas Llosa', 'Perú'),
(9, 'José', 'Saramago', 'Portugal'),
(10, 'Isabel', 'Allende', 'Chile');

-- 3. Categorías
INSERT INTO CATEGORIA VALUES 
(1, 'Terror'),
(2, 'Realismo Mágico'),
(3, 'Ciencia Ficción'),
(4, 'Fantasía'),
(5, 'Drama'),
(6, 'Ensayo'),
(7, 'Poesía'),
(8, 'Suspenso'),
(9, 'Novela'),
(10, 'Historia');

-- 4. Usuarios
INSERT INTO USUARIO VALUES 
(1, 'Carlos Ruiz', '555-0101', 'carlos@mail.com'),
(2, 'Ana García', '555-0202', 'ana@mail.com'),
(3, 'Luis Pérez', '555-0303', 'luis@mail.com'),
(4, 'María López', '555-0404', 'maria@mail.com'),
(5, 'Juan Mora', '555-0505', 'juan@mail.com'),
(6, 'Elena Sanz', '555-0606', 'elena@mail.com'),
(7, 'Pablo Soto', '555-0707', 'pablo@mail.com'),
(8, 'Rosa Díaz', '555-0808', 'rosa@mail.com'),
(9, 'Jorge Cano', '555-0909', 'jorge@mail.com'),
(10, 'Lucía Gil', '555-0000', 'lucia@mail.com');

-- 5. Libros
INSERT INTO LIBRO VALUES 
(101, 'El Resplandor', '97801', 1977, 2),
(102, 'Cien años de soledad', '97802', 1967, 3),
(103, 'Pedro Páramo', '97803', 1955, 6),
(104, '1984', '97804', 1949, 2),
(105, 'Rayuela', '97805', 1963, 3),
(106, 'El Aleph', '97806', 1949, 4),
(107, 'Harry Potter', '97807', 1997, 8),
(108, 'La ciudad y los perros', '97808', 1963, 1),
(109, 'It', '97809', 1986, 2),
(110, 'Ensayo sobre la ceguera', '97810', 1995, 3);

-- 6. Libro_Autor
INSERT INTO LIBRO_AUTOR VALUES 
(101, 1),
(102, 2),
(103, 3),
(104, 4),
(105, 5),
(106, 6),
(107, 7),
(108, 8),
(109, 1),
(110, 9);

-- 7. Libro_Categoria
INSERT INTO LIBRO_CATEGORIA VALUES 
(101, 1),
(102, 2),
(103, 2),
(104, 3),
(105, 9),
(106, 9),
(107, 4),
(108, 9),
(109, 1),
(110, 5);

-- 8. Ejemplares
INSERT INTO EJEMPLAR VALUES 
(1001, 101, 'Excelente'),
(1002, 101, 'Dañado'),
(1003, 102, 'Bueno'),
(1004, 103, 'Excelente'),
(1005, 104, 'Bueno'),
(1006, 105, 'Nuevo'),
(1007, 106, 'Excelente'),
(1008, 107, 'Bueno'),
(1009, 108, 'Nuevo'),
(1010, 109, 'Bueno');

-- 9. Préstamos
INSERT INTO PRESTAMO VALUES 
(1, 1, 1001, '2025-12-01', '2025-12-10', '2025-12-09'),
(2, 2, 1003, '2025-12-01', '2025-12-10', '2025-12-15'),
(3, 3, 1004, '2025-12-02', '2025-12-12', '2025-12-12'),
(4, 4, 1005, '2025-12-02', '2025-12-12', '2025-12-16'),
(5, 5, 1006, '2026-01-01', '2026-01-10', NULL),
(6, 6, 1007, '2026-01-01', '2026-01-10', '2026-01-08'),
(7, 7, 1008, '2026-01-02', '2026-01-12', '2026-01-12'),
(8, 8, 1009, '2026-01-02', '2026-01-12', NULL),
(9, 9, 1010, '2026-01-03', '2026-01-13', '2026-01-20'),
(10, 10, 1002, '2026-01-03', '2026-01-13', '2026-01-13');

-- 10. Multas
INSERT INTO MULTA VALUES 
(1, 2, 25.50, 'Pagado'),
(2, 4, 40.00, 'Pendiente'),
(3, 9, 60.00, 'Pendiente');