# README – Base de Datos para Gestión de Proyectos

## Descripción del proyecto
Este repositorio contiene el modelo de base de datos diseñado para gestionar la información de proyectos dentro de una empresa. El objetivo es almacenar datos sobre proyectos, empleados, departamentos y las asignaciones de empleados a proyectos, cumpliendo con la **Tercera Forma Normal (3FN)** para eliminar redundancias y evitar anomalías de actualización, inserción y eliminación. [geeksforgeeks](https://www.geeksforgeeks.org/dbms/third-normal-form-3nf/)

## Archivos incluidos
- `base_creation.sql` – Script completo para crear la base de datos (tablas, claves primarias, claves foráneas y restricciones).
- `README.md` – Este archivo.

## Modelo relacional (3FN)

### Tablas

| Tabla | Descripción | Columnas principales | Clave primaria | Claves foráneas |
|-------|-------------|----------------------|----------------|-----------------|
| **Departamentos** | Información de cada departamento | `ID_Departamento`, `Nombre`, `Ubicacion`, `ID_Jefe` | `ID_Departamento` | `ID_Jefe → Empleados(ID_Empleado)` |
| **Empleados** | Datos de los empleados | `ID_Empleado`, `Nombre`, `Apellido`, `Fecha_Contratacion`, `ID_Departamento` | `ID_Empleado` | `ID_Departamento → Departamentos(ID_Departamento)` |
| **Proyectos** | Características de cada proyecto | `ID_Proyecto`, `Nombre_Proyecto`, `Fecha_Inicio`, `Fecha_Finalizacion` | `ID_Proyecto` | — |
| **Asignaciones** | Relación muchos‑a‑muchos entre Empleados y Proyectos (con métricas) | `ID_Empleado`, `ID_Proyecto`, `Fecha_Asignacion`, `Horas_Asignadas` | `(ID_Empleado, ID_Proyecto, Fecha_Asignacion)` | `ID_Empleado → Empleados(ID_Empleado)`<br>`ID_Proyecto → Proyectos(ID_Proyecto)` |

### Cumplimiento de 3FN
- Cada tabla tiene una **clave primaria** que identifica unívocamente sus filas.
- Todos los atributos no‑clave dependen **funcionalmente** únicamente de la clave primaria (no hay dependencias parciales).
- No existen **dependencias transitivas** entre atributos no‑clave dentro de una misma tabla (ej.: en `Departamentos`, `Ubicacion` no depende de `Nombre`; en `Empleados`, `Fecha_Contratacion` no depende de `Apellido`, etc.). [digitalocean](https://www.digitalocean.com/community/tutorials/database-normalization)
- Las relaciones entre tablas se modelan mediante claves foráneas, garantizando integridad referencial sin duplicar información. [freecodecamp](https://www.freecodecamp.org/news/database-normalization-1nf-2nf-3nf-table-examples/)

## Instrucciones de creación y ejecución

1. **Preparar el entorno**  
   - Instalar un SGBD relacional (MySQL, MariaDB, PostgreSQL, etc.).  
   - Crear una base de datos vacía, por ejemplo:  
     ```sql
     CREATE DATABASE gestion_proyectos;
     USE gestion_proyectos;
     ```

2. **Ejecutar el script**  
   - Copiar el contenido de `base_creation.sql` en el cliente SQL y ejecutarlo, o bien:  
     ```bash
     mysql -u tu_usuario -p gestion_proyectos < base_creation.sql
     ```

3. **Verificar la creación**  
   - Listar tablas:  
     ```sql
     SHOW TABLES;
     ```
   - Inserta algunos registros de prueba para validar las restricciones de claves foráneas.

4. **Consultas de ejemplo**  
   - Obtener todos los proyectos con su duración:  
     ```sql
     SELECT Nombre_Proyecto,
            DATEDIFF(IFNULL(Fecha_Finalizacion, CURDATE()), Fecha_Inicio) AS Dias_Duracion
     FROM Proyectos;
     ```
   - Listar empleados asignados a un proyecto y las horas asignadas:  
     ```sql
     SELECT e.Nombre, e.Apellido, a.Horas_Asignadas, a.Fecha_Asignacion
     FROM Asignaciones a
     JOIN Empleados e ON a.ID_Empleado = e.ID_Empleado
     WHERE a.ID_Proyecto = 1;
     ```

## Diagrama ER (opcional)
El archivo `foto1.webp` muestra gráficamente las entidades y sus relaciones:
- **Departamentos** 1→* **Empleados** (un departamento tiene muchos empleados; cada empleado pertenece a un departamento).  
- **Empleados** *→* **Proyectos** a través de **Asignaciones** (relación muchos‑a‑muchos con atributos `Horas_Asignadas` y `Fecha_Asignacion`).  
- **Proyectos** independiente, vinculado solo mediante la tabla de asignaciones.

![Deamgrama](assets/foto1.webp)

## Normalización paso a paso (resumen)

1. **Primera Forma Normal (1FN)** – Cada columna contiene valores atómicos; no hay grupos repetitivos.  
2. **Segunda Forma Normal (2FN)** – Con claves primarias simples (excepto la compuesta de `Asignaciones`) se eliminan dependencias parciales.  
3. **Tercera Forma Normal (3FN)** – Se eliminan dependencias transitivas trasladando atributos que dependían de otros no‑clave a sus propias tablas (ej.: el nombre del jefe se mantiene en `Empleados`, no en `Departamentos`). [scribd](https://www.scribd.com/document/689471347/dbLab4)

## Contribución
Si deseas mejorar el modelo (añadir índices, tablas de historial, etc.):
1. Fork el repositorio.  
2. Crea una rama con tu feature (`git checkout -b feature/nombre`).  
3. Realiza los cambios y confirma (`git commit -m "Descripción"`).  
4. Envía un Pull Request.