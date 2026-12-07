create or replace view fabriperezchauca.gold.mv_ventas
with metrics
language yaml
as $$
version: 1.1
comment: "Métricas de ventas sobre la OBT"
source: fabriperezchauca.gold.ventas_obt

fields:
    - name: mes
      expr: mes
    - name: estado_mes
      expr: estado_mes
    - name: dias_con_ventas_mes
      expr: dias_con_ventas_mes
    - name: producto
      expr: producto
    - name: es_resumen_ventas
      expr: es_resumen_ventas
    - name: descuento
      expr: descuento
    - name: forma_pago
      expr: forma_pago
    - name: categoria
      expr: categoria

measures:
    - name: venta_neta
      expr: sum(total)
      comment: "Suma de total de las ventas"
    - name: dias_con_ventas
      expr: max(dias_con_ventas_mes)
    - name: unidades
      expr: sum(cantidad)
    - name: valor_lista
      expr: sum(cantidad * precio_original)
      comment: "Es la suma del precio orignal del mismo item"
    - name: descuentos
      expr: sum(descuento)
    - name: recargos
      expr: sum(recargo)
    - name: formas_pago
      expr: coalesce(forma_pago, "sin_registrar")
    - name: categorias
      expr: coalesce(categoria, "sin_registrar")
$$;