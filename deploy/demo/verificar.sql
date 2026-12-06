-- =====================================================================
--  Consistencia de los datos de demostracion (Jobsy_API#30).
--  Cada fila es un problema con su cantidad; cargar.sh falla si alguna > 0.
--    psql -d jobsy_api -f demo/verificar.sql
-- =====================================================================
WITH problemas(problema, cantidad) AS (
    SELECT 'perfiles con total_resenas distinto de sus resenas', count(*)
    FROM empleo.perfiles_empleado p
    WHERE p.total_resenas <> (SELECT count(*) FROM empleo.resenas r WHERE r.id_reviewed = p.id_usuarios AND r.activo)
  UNION ALL
    SELECT 'perfiles con total_trabajos distinto de sus contrataciones completadas', count(*)
    FROM empleo.perfiles_empleado p
    WHERE p.total_trabajos <> (SELECT count(*) FROM empleo.contrataciones c
                               JOIN catalogo.estados e ON e.id_estado = c.id_estado AND e.nombre = 'completada'
                               WHERE c.id_empleado = p.id_usuarios)
  UNION ALL
    SELECT 'productos con total_resenas distinto de sus resenas', count(*)
    FROM tienda.productos p
    WHERE p.total_resenas <> (SELECT count(*) FROM tienda.resenas_productos r WHERE r.id_productos = p.id_productos AND r.activo)
  UNION ALL
    SELECT 'resenas de empleo sin contratacion completada', count(*)
    FROM empleo.resenas r
    WHERE r.activo AND NOT EXISTS (
        SELECT 1 FROM empleo.contrataciones c
        JOIN catalogo.estados e ON e.id_estado = c.id_estado AND e.nombre = 'completada'
        WHERE c.id_postulaciones = r.id_postulaciones)
  UNION ALL
    SELECT 'resenas de producto sin pedido entregado del autor', count(*)
    FROM tienda.resenas_productos r
    WHERE r.activo AND NOT EXISTS (
        SELECT 1 FROM tienda.pedido_items i
        JOIN tienda.facturacion f ON f.id_pedidos = i.id_pedidos AND f.id_usuarios = r.id_usuarios
        JOIN catalogo.estados e ON e.id_estado = f.id_estado
             AND e.nombre IN ('entregado', 'devolucion_solicitada', 'reembolsado')
        WHERE i.id_productos = r.id_productos)
  UNION ALL
    SELECT 'imagenes con dominio externo', count(*) FROM (
        SELECT foto_url AS u FROM core.usuarios
        UNION ALL SELECT url_foto FROM empleo.oferta_fotos
        UNION ALL SELECT imagen_url FROM tienda.productos
        UNION ALL SELECT imagenes FROM tienda.productos) x
    WHERE x.u ~* 'https?://'
  UNION ALL
    SELECT 'usuarios de demo sin aceptacion legal', count(*)
    FROM core.usuarios u
    WHERE u.correo LIKE '%@jobsy.co'
      AND NOT EXISTS (SELECT 1 FROM soporte.auditoria a WHERE a.id_usuarios = u.id_usuarios AND a.accion = 'aceptacion_legal')
  UNION ALL
    SELECT 'pedidos enviados sin guia', count(*)
    FROM tienda.facturacion f JOIN catalogo.estados e ON e.id_estado = f.id_estado
    WHERE e.nombre IN ('enviado', 'entregado') AND coalesce(f.numero_guia, '') = ''
  UNION ALL
    SELECT 'pedidos sin articulos', count(*)
    FROM tienda.facturacion f WHERE NOT EXISTS (SELECT 1 FROM tienda.pedido_items i WHERE i.id_pedidos = f.id_pedidos)
  UNION ALL
    SELECT 'estados de oferta sin ejemplo', count(*)
    FROM catalogo.estados e
    WHERE e.contexto = 'oferta' AND NOT EXISTS (SELECT 1 FROM empleo.ofertas o WHERE o.id_estado = e.id_estado)
  UNION ALL
    SELECT 'estados de pedido sin ejemplo', count(*)
    FROM catalogo.estados e
    WHERE e.contexto = 'pedido' AND NOT EXISTS (SELECT 1 FROM tienda.facturacion f WHERE f.id_estado = e.id_estado)
  UNION ALL
    SELECT 'correos duplicados', count(*) FROM (SELECT correo FROM core.usuarios GROUP BY correo HAVING count(*) > 1) d
)
SELECT problema, cantidad FROM problemas WHERE cantidad > 0;
