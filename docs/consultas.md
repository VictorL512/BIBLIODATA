# Colección de 20 Consultas BIBLIODATA

Consultas adaptadas a los datos reales (Autores: Stephen King, García Márquez, etc.) y al esquema normalizado.

## Parte I: Operadores Básicos (5 Consultas)

### 1. Selección Simple
**Consulta:** Libros publicados después del año 1980 (Libros modernos).
* **AR:** σ año_publicacion > 1980 (LIBRO)
* **CRT:** { t | LIBRO(t) ∧ t.año_publicacion > 1980 }
* **SQL:** SELECT * FROM LIBRO WHERE año_publicacion > 1980;

### 2. Proyección y Selección
**Consulta:** Títulos e ISBN de libros de la editorial 'Alfaguara' (ID 3).
* **AR:** π titulo, isbn (σ id_editorial = 3 (LIBRO))
* **CRT:** { t.titulo, t.isbn | LIBRO(t) ∧ t.id_editorial = 3 }
* **SQL:** SELECT titulo, isbn FROM LIBRO WHERE id_editorial = 3;

### 3. Unión
**Consulta:** Lista unificada de correos de usuarios y editoriales para marketing.
* **AR:** π email (USUARIO) ∪ π email (EDITORIAL)
* **CRT:** { t.email | USUARIO(t) } ∪ { t.email | EDITORIAL(t) }
* **SQL:** SELECT email FROM USUARIO UNION SELECT email FROM EDITORIAL;

### 4. Intersección (Simulada con Join)
**Consulta:** IDs de préstamos que tienen una multa registrada.
* **AR:** π id_prestamo (PRESTAMO) ∩ π id_prestamo (MULTA)
* **CRT:** { p.id_prestamo | PRESTAMO(p) ∧ ∃ m (MULTA(m) ∧ m.id_prestamo = p.id_prestamo) }
* **SQL:** SELECT id_prestamo FROM PRESTAMO INTERSECT SELECT id_prestamo FROM MULTA;

### 5. Diferencia (Resta)
**Consulta:** Autores que NO tienen ningún libro registrado en el catálogo actual.
* **AR:** π id_autor (AUTOR) - π id_autor (LIBRO_AUTOR)
* **CRT:** { a.id_autor | AUTOR(a) ∧ ¬∃ la (LIBRO_AUTOR(la) ∧ la.id_autor = a.id_autor) }
* **SQL:** SELECT id_autor FROM AUTOR EXCEPT SELECT id_autor FROM LIBRO_AUTOR;


## Parte II: Reuniones (Joins) (5 Consultas)

### 6. Reunión Natural (Múltiple)
**Consulta:** Mostrar Título del libro y Nombre de su Categoría.
* **AR:** π titulo, nombre (LIBRO ⋈ LIBRO_CATEGORIA ⋈ CATEGORIA)
* **SQL:** SELECT L.titulo, C.nombre 
  FROM LIBRO L 
  JOIN LIBRO_CATEGORIA LC ON L.id_libro = LC.id_libro
  JOIN CATEGORIA C ON LC.id_categoria = C.id_categoria;

### 7. Theta Join
**Consulta:** Préstamos realizados por el usuario 'Carlos Ruiz' (ID 1).
* **AR:** PRESTAMO ⋈ (PRESTAMO.id_usuario = USUARIO.id_usuario ∧ USUARIO.nombre = 'Carlos Ruiz') USUARIO
* **SQL:** SELECT P.* FROM PRESTAMO P 
  JOIN USUARIO U ON P.id_usuario = U.id_usuario 
  WHERE U.nombre = 'Carlos Ruiz';

### 8. Left Outer Join
**Consulta:** Listado de todos los autores y sus libros (mostrando NULL si no tienen obras).
* **AR:** AUTOR ⟕ (LIBRO_AUTOR ⋈ LIBRO)
* **SQL:** SELECT A.nombre, L.titulo 
  FROM AUTOR A 
  LEFT JOIN LIBRO_AUTOR LA ON A.id_autor = LA.id_autor
  LEFT JOIN LIBRO L ON LA.id_libro = L.id_libro;

### 9. Reunión de Cuatro Tablas
**Consulta:** Detalle completo: Usuario, Título prestado, Fecha Salida y Estado del ejemplar.
* **SQL:** SELECT U.nombre, L.titulo, P.fecha_salida, E.estado_fisico
  FROM USUARIO U 
  JOIN PRESTAMO P ON U.id_usuario = P.id_usuario
  JOIN EJEMPLAR E ON P.id_ejemplar = E.id_ejemplar
  JOIN LIBRO L ON E.id_libro = L.id_libro;

### 10. Semi-Join (Exists)
**Consulta:** Autores que han escrito libros clasificados como 'Realismo Mágico' (ID 2).
* **SQL:** SELECT nombre FROM AUTOR A
  WHERE EXISTS (
    SELECT 1 FROM LIBRO_AUTOR LA
    JOIN LIBRO_CATEGORIA LC ON LA.id_libro = LC.id_libro
    WHERE LA.id_autor = A.id_autor AND LC.id_categoria = 2
  );


## Parte III: Agrupación y Agregación (5 Consultas)

### 11. Count Simple
**Consulta:** Cantidad total de multas registradas en el sistema.
* **AR:** F_COUNT(id_monto) (MULTA)
* **SQL:** SELECT COUNT(id_monto) FROM MULTA;

### 12. Group By
**Consulta:** Cantidad de libros escritos por cada Autor (ID).
* **AR:** G_id_autor F_COUNT(id_libro) (LIBRO_AUTOR)
* **SQL:** SELECT id_autor, COUNT(id_libro) FROM LIBRO_AUTOR GROUP BY id_autor;

### 13. Sum y Join
**Consulta:** Total de dinero recaudado (solo multas con estado 'Pagado').
* **SQL:** SELECT SUM(monto) FROM MULTA WHERE estado = 'Pagado';

### 14. Max
**Consulta:** Año del libro más reciente en la biblioteca.
* **AR:** G F_MAX(año_publicacion) (LIBRO)
* **SQL:** SELECT MAX(año_publicacion) FROM LIBRO;

### 15. Having
**Consulta:** Categorías que tienen asignados 2 o más libros.
* **SQL:** SELECT id_categoria, COUNT(*) FROM LIBRO_CATEGORIA GROUP BY id_categoria HAVING COUNT(*) >= 2;


## Parte IV: División (3 Consultas)

### 16. El Fanático del Terror
**Consulta:** Usuarios que han leído **todos** los libros de la categoría 'Terror' (ID 1: El Resplandor, It).
* **SQL:** SELECT nombre FROM USUARIO u
  WHERE NOT EXISTS (
    SELECT id_libro FROM LIBRO_CATEGORIA WHERE id_categoria = 1
    EXCEPT
    SELECT E.id_libro 
    FROM PRESTAMO P JOIN EJEMPLAR E ON P.id_ejemplar = E.id_ejemplar 
    WHERE P.id_usuario = u.id_usuario
  );

### 17. Colección Completa de Autor
**Consulta:** Usuarios que han leído **todos** los libros de 'Stephen King' (ID 1).
* **SQL:**
  SELECT nombre FROM USUARIO u
  WHERE NOT EXISTS (
     SELECT id_libro FROM LIBRO_AUTOR WHERE id_autor = 1
     EXCEPT
     SELECT E.id_libro 
     FROM PRESTAMO P JOIN EJEMPLAR E ON P.id_ejemplar = E.id_ejemplar 
     WHERE P.id_usuario = u.id_usuario
  );

### 18. Préstamos Totales de un Libro
**Consulta:** Usuarios que han pedido prestados **todos** los ejemplares existentes del libro 'Pedro Páramo' (ID 103).
* **SQL:** SELECT id_usuario FROM USUARIO u 
  WHERE NOT EXISTS (
     SELECT id_ejemplar FROM EJEMPLAR WHERE id_libro = 103
     EXCEPT
     SELECT id_ejemplar FROM PRESTAMO WHERE id_usuario = u.id_usuario
  );


## Parte V: Cuantificadores Universales (2 Consultas)

### 19. Autores Exclusivos
**Consulta:** Autores que escriben **únicamente** en la categoría 'Realismo Mágico' (ID 2).
* **SQL:** SELECT A.nombre FROM AUTOR A
  JOIN LIBRO_AUTOR LA ON A.id_autor = LA.id_autor
  JOIN LIBRO_CATEGORIA LC ON LA.id_libro = LC.id_libro
  GROUP BY A.nombre
  HAVING COUNT(CASE WHEN LC.id_categoria <> 2 THEN 1 END) = 0;

### 20. Historial de Pagos Perfecto
**Consulta:** Multas donde **todos** los registros de un préstamo específico han sido 'Pagado' (útil si un préstamo genera múltiples cargos parciales).
* **SQL:**
  SELECT id_prestamo FROM MULTA
  GROUP BY id_prestamo
  HAVING COUNT(CASE WHEN estado <> 'Pagado' THEN 1 END) = 0;