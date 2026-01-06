# BIBLIODATA: Sistema de Gestión Bibliotecario

**Base de Datos:** `biblioteca`

**Aumno:** `Lima Cordova Victor Francisco`

## 1. Descripción del Dominio
BIBLIODATA es un sistema relacional robusto diseñado para la gestión de información de una biblioteca. Este modelo normalizado maneja relaciones muchos a muchos entre libros, autores y categorías. Administra el inventario de ejemplares físicos, el control de usuarios, y el ciclo de vida de los préstamos con sus respectivas fechas de salida, entrega programada y entrega real, incluyendo un sistema de multas por retrasos.

## 2. Esquema de Base de Datos
El sistema se basa en 10 tablas interconectadas:
1. **EDITORIAL**: Empresas publicadoras.
2. **AUTOR**: Escritores (Nombre, Apellido, Nacionalidad).
3. **CATEGORIA**: Clasificación de libros.
4. **USUARIO**: Lectores registrados.
5. **LIBRO**: Catálogo 
6. **LIBRO_AUTOR**: Tabla (M:N) entre Libros y Autores.
7. **LIBRO_CATEGORIA**: Tabla (M:N) entre Libros y Categorías.
8. **EJEMPLAR**: Unidades físicas con estado físico.
9. **PRESTAMO**: Registro transaccional (Fecha salida/entrega).
10. **MULTA**: Sanciones económicas vinculadas a préstamos.

## 3. Instalación
1. Ejecutar `database/schema.sql` para crear la estructura.
2. Ejecutar `database/data.sql` para cargar los datos de prueba.

3. Consultar `docs/20_consultas.md` para ver el análisis de consultas.
