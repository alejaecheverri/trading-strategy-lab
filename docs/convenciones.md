# Convenciones del proyecto

## 1. Capas (arquitectura medallion)

| Capa   | Qué contiene                          | Regla de oro                              |
|--------|---------------------------------------|-------------------------------------------|
| bronze | Datos crudos, tal como llegan         | Nunca se editan a mano. Solo lectura.     |
| silver | Datos limpios, tipados y sin duplicados | Una fila = una entidad clara, con clave única |
| gold   | Tablas listas para análisis           | Responden una pregunta concreta           |

Flujo: bronze → silver → gold. Gold nunca lee directo de bronze.

## 2. Nombres

- Todo en minúsculas y snake_case: `estrategias_catalogo`.
- Sin tildes, ñ ni espacios en nombres de tablas y columnas.
- Silver usa el prefijo `stg_` (ej. `stg_estrategias`).
- Gold usa `fct_` para hechos/medidas y `dim_` para catálogos (ej. `dim_estrategias`).
- Columnas:
  - Identificadores: `<entidad>_id` (ej. `estrategia_id`)
  - Booleanos: `es_` o `tiene_` (ej. `es_activa`)
  - Fechas: `fecha_` (ej. `fecha_registro`)

## 3. Reglas de limpieza en silver

- Tipos de dato correctos (números como números, fechas como fechas).
- Texto sin espacios sobrantes al inicio o al final.
- Valores vacíos convertidos a NULL.
- Sin filas duplicadas; cada tabla tiene una clave única.

## 4. Estilo SQL

- Palabras clave en MAYÚSCULAS (`SELECT`, `FROM`, `WHERE`).
- Una columna por línea.
- Usar CTEs (`WITH ... AS`) en lugar de subconsultas anidadas.
- Comentario al inicio de cada archivo explicando qué hace.
- Archivos en `src/sql/<capa>/<nombre_tabla>.sql`.

## 5. Git

- Un commit por cambio lógico.
- Mensajes en presente y en español: "agrega capa silver de estrategias".