# Actividad M5 L4 - Modificación y Eliminación de Tablas

Este proyecto corresponde a la actividad M5 L4 del módulo de Bases de Datos Relacionales.

El objetivo de esta actividad fue trabajar con modificación de estructuras de tablas utilizando sentencias DDL en SQL, además de practicar operaciones de eliminación y truncado de datos en PostgreSQL.

Durante el desarrollo de la actividad se realizaron modificaciones sobre las tablas `empleados` y `departamentos`, aplicando restricciones y relaciones entre tablas mediante claves primarias y foráneas.

---

# Contenidos Trabajados

- ALTER TABLE
- ADD COLUMN
- SET NOT NULL
- PRIMARY KEY
- FOREIGN KEY
- DROP TABLE
- TRUNCATE
- Integridad referencial
- Relaciones entre tablas

---

# Actividades Realizadas

## Creación de tablas

Se crearon las tablas `departamentos` y `empleados`, estableciendo una relación mediante una clave foránea.

La tabla `empleados` depende de `departamentos` a través del campo `departamento_id`.

---

## Modificación de tablas

Se agregaron nuevas columnas:

- `fecha_ingreso` en la tabla `empleados`
- `ubicacion` en la tabla `departamentos`

También se modificó el campo `correo` para que no permita valores nulos utilizando `SET NOT NULL`.

---

## Restricciones y relaciones

Se trabajó con:

- Claves primarias (`PRIMARY KEY`)
- Claves foráneas (`FOREIGN KEY`)
- Restricciones `NOT NULL`

Estas restricciones permiten mantener la integridad y consistencia de los datos almacenados.

---

## Eliminación y truncado de tablas

Se realizaron pruebas utilizando:

- `DROP TABLE`
- `TRUNCATE`
- `DELETE`

Además, se analizó la diferencia entre eliminar registros individuales y vaciar completamente una tabla.

---

# Diferencia entre DELETE y TRUNCATE

`DELETE` elimina registros de forma individual y puede utilizar condiciones mediante `WHERE`, mientras que `TRUNCATE` elimina todos los registros de una tabla de manera rápida y completa sin utilizar condiciones. Ambos mantienen la estructura de la tabla, pero `TRUNCATE` suele ser más eficiente cuando se desea vaciar completamente una tabla.

---

# Tecnologías Utilizadas

- PostgreSQL
- Docker
- Docker Compose
- SQL
- GitHub

---

# Estructura de las Tablas

## Tabla departamentos

```sql
CREATE TABLE departamentos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    ubicacion VARCHAR(100)
);
```

---

## Tabla empleados

```sql
CREATE TABLE empleados (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    departamento_id INTEGER,
    fecha_ingreso DATE,

    FOREIGN KEY (departamento_id)
    REFERENCES departamentos(id)
);
```

---

# Captura de tablas

![tabla departamentos](departamentos.png)

---

![tabla prueba](prueba.png)