-- =====================================================================
--  Demo: analiticas con 12 meses de historia y resenas de producto
--  (Jobsy_API#30). Requiere demo/01 a 03 y initdb/06.
--    * reparte la fecha de alta de usuarios, ofertas, postulaciones y
--      contrataciones de la demo en los ultimos 12 meses, con una regla
--      fija por id, para que Admin > Analiticas tenga series y variaciones;
--    * resenas de producto solo de compradores validos: laura (1) resena
--      lo que recibio en su pedido entregado (verificado = true).
--  Idempotente: si ya existe la resena de demo, no hace nada.
-- =====================================================================
SELECT EXISTS (SELECT 1 FROM tienda.resenas_productos WHERE titulo LIKE 'Demo:%') AS historia_cargada \gset
\if :historia_cargada
\echo 'historial y resenas de demo ya cargados: se omite'
\else
BEGIN;

UPDATE core.usuarios SET creado_en = date_trunc('day', now()) - make_interval(months => id_usuarios % 12, days => id_usuarios % 27)
WHERE correo LIKE '%@jobsy.co';
UPDATE empleo.ofertas SET creado_en = date_trunc('day', now()) - make_interval(months => id_ofertas % 12, days => id_ofertas % 27);
UPDATE empleo.postulaciones SET postulado_en = date_trunc('day', now()) - make_interval(months => id_postulaciones % 12, days => id_postulaciones % 27);
UPDATE empleo.contrataciones SET creado_en = date_trunc('day', now()) - make_interval(months => id_contrataciones % 12, days => id_contrataciones % 27);

-- El pedido entregado de laura lleva un producto si no tenia (para resenar con compra valida).
INSERT INTO tienda.pedido_items (id_pedidos, id_productos, cantidad, precio_unitario, subtotal)
SELECT f.id_pedidos, p.id_productos, 1, p.precio, p.precio
FROM tienda.facturacion f
JOIN catalogo.estados e ON e.id_estado = f.id_estado AND e.contexto = 'pedido' AND e.nombre = 'entregado'
CROSS JOIN LATERAL (SELECT id_productos, precio FROM tienda.productos ORDER BY id_productos LIMIT 2) p
WHERE f.id_usuarios = 1
  AND NOT EXISTS (SELECT 1 FROM tienda.pedido_items i WHERE i.id_pedidos = f.id_pedidos);

INSERT INTO tienda.resenas_productos (id_productos, id_usuarios, autor, calificacion, titulo, comentario, verificado)
SELECT DISTINCT ON (i.id_productos) i.id_productos, 1, 'Laura Martínez', 5 - (i.id_productos % 3),
       'Demo: compra verificada', 'Reseña de demostración de un producto recibido.', true
FROM tienda.pedido_items i
JOIN tienda.facturacion f ON f.id_pedidos = i.id_pedidos AND f.id_usuarios = 1
JOIN catalogo.estados e ON e.id_estado = f.id_estado AND e.contexto = 'pedido' AND e.nombre = 'entregado'
WHERE NOT EXISTS (SELECT 1 FROM tienda.resenas_productos r WHERE r.id_productos = i.id_productos AND r.id_usuarios = 1 AND r.activo);

COMMIT;
\endif
