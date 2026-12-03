-- Resenas de productos (Jobsy_API#30). Es la migracion Up() de
--   Tienda_APi/database/migrations/20261126_150000_resenas_productos.go
-- Una base nueva creada solo con initdb no tenia la tabla, asi que las
-- resenas de la tienda fallaban; 10_resena_unica_producto.sql la necesita.
-- Idempotente.
CREATE TABLE IF NOT EXISTS tienda.resenas_productos (
    id_resenas_productos SERIAL PRIMARY KEY,
    id_productos INT NOT NULL REFERENCES tienda.productos(id_productos),
    id_usuarios INT NOT NULL REFERENCES core.usuarios(id_usuarios),
    autor VARCHAR(120) NOT NULL,
    calificacion INT NOT NULL CHECK (calificacion BETWEEN 1 AND 5),
    titulo VARCHAR(120) NOT NULL,
    comentario TEXT NOT NULL,
    fotos TEXT NOT NULL DEFAULT '[]',
    verificado BOOLEAN NOT NULL DEFAULT false,
    activo BOOLEAN NOT NULL DEFAULT true,
    creado_en TIMESTAMP NOT NULL DEFAULT NOW(),
    actualizado_en TIMESTAMP NOT NULL DEFAULT NOW()
);
