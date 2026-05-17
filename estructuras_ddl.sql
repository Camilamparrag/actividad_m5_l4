--1. Creación de tablas 

CREATE TABLE departamentos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL  
);

CREATE TABLE empleados (
    id SERIAL PRIMARY KEY, 
    nombre VARCHAR(100) NOT NULL,  
    correo VARCHAR(100),  
    departamento_id INTEGER, 

    FOREIGN KEY (departamento_id)
    REFERENCES departamentos(id)
);

-- La clave primaria (PRIMARY KEY) permite identificar de manera única cada registro de una tabla.
-- Se utiliza en el campo id para evitar registros duplicados y facilitar las relaciones entre tablas.
-- NOT NULL indica que el campo es obligatorio y no puede quedar vacío.
-- Esta relación indica que un empleado pertenece a un departamento.
-- También permite mantener la integridad referencial entre ambas tablas.

-- 2. Modificar tablas existentes

--Agrega nuevas columnas a las tablas creadas:

-- A empleados: un campo fecha_ingreso DATE
ALTER TABLE empleados
ADD COLUMN fecha_ingreso DATE;

-- A departamentos: un campo ubicacion VARCHAR(100)
ALTER TABLE departamentos
ADD COLUMN ubicacion VARCHAR(100);

-- Modifica el campo correo de empleados para que no permita nulos (SET NOT NULL)
ALTER TABLE empleados
ALTER COLUMN correo SET NOT NULL;

-- Intenta modificar una clave primaria y documenta qué ocurre

--Al intentar modificar una clave primaria, PostgreSQL lo impide ya que tiene relacion con claves foráneas desde otra tabla.
--Las claves primarias son fundamentales porque garantizan la unicidad de los registros y mantienen la integridad referencial.

-- 3. Eliminar y truncar tablas

-- Escribe una sentencia para eliminar la tabla empleados (teniendo en cuenta su relación con departamentos).
DROP TABLE empleados;

-- Crea una tabla temporal de prueba, inserta un par de registros, y luego ejecuta un TRUNCATE sobre ella.
CREATE TABLE prueba (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50)
);

INSERT INTO prueba (nombre)
VALUES
('Registro 1'),
('Registro 2');

TRUNCATE TABLE prueba;

-- Comenta la diferencia entre DELETE y TRUNCATE.

--DELETE y TRUNCATE permiten eliminar datos de una tabla, pero funcionan de manera diferente. DELETE elimina registros de forma
--individual y puede utilizar la cláusula WHERE para borrar solo ciertos datos específicos, mientras que TRUNCATE elimina todos 
--los registros de una tabla de manera rápida y completa sin utilizar condiciones. Además, TRUNCATE suele ser más eficiente cuando
--se necesita vaciar completamente una tabla, manteniendo igualmente su estructura.