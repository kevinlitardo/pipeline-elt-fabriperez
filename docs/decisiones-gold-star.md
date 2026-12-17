# Decisiones de gold (modelo estrella)

Modelo de práctica. El modelo oficial del proyecto es la OBT: con un solo hecho y sin datos de clientes ni costos, la estrella no aporta ventajas.

## Tablas

- `fact_venta`: una fila por producto vendido en una fecha. Guarda las medidas y las claves de las dimensiones.
- `dim_producto`: una fila por producto, con su categoría y si es un resumen de ventas.
- `dim_fecha`: calendario generado, con una fila por día, haya ventas o no.

## Decisiones

- `forma_pago`, `talla` y `observaciones` quedan en el hecho como dimensiones degeneradas: no tienen otros atributos que justifiquen una tabla.
- `talla` va en el hecho y no en `dim_producto`, porque el mismo producto se vende en distintas tallas.
- `categoria` va dentro de `dim_producto`. Separarla en su propia tabla sería snowflake.
- `dim_producto` usa una clave numérica autogenerada. `dim_fecha` usa la fecha como número (yyyyMMdd).
- Las ventas sin producto apuntan a un miembro desconocido (clave -1, "sin registrar"), para que ninguna venta quede sin clave.
- `dim_fecha` no necesita miembro desconocido: en silver no hay ventas sin fecha.
- Las tablas del modelo son tablas. Los KPIs son vistas.
- `estado_mes` se calcula en el KPI 1 y los demás KPIs lo reutilizan, para no repetir la regla.

## Validación

- `fact_venta` tiene las mismas filas y el mismo total que silver.
- Los 5 KPIs dan los mismos resultados que en la OBT.

## SCD tipo 2 (práctica)

- `dim_producto` sigue siendo tipo 1: se reconstruye completa y todas las ventas usan la categoría actual.
- `dim_producto_scd2` guarda una fila por versión de cada producto, con `valid_from`, `valid_to` e `is_current`.
- La tabla se crea una sola vez: reconstruirla borraría el historial.
- Las ventas se unen con la versión vigente en su fecha. La categoría actual se obtiene con `is_current = true`.