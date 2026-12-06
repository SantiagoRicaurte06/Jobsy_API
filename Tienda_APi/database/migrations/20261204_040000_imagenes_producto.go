package main

import (
	"github.com/beego/beego/v2/client/orm/migration"
)

// DO NOT MODIFY
type ImagenesProducto_20261204_040000 struct {
	migration.Migration
}

// DO NOT MODIFY
func init() {
	m := &ImagenesProducto_20261204_040000{}
	m.Created = "20261204_040000"

	migration.Register("ImagenesProducto_20261204_040000", m)
}

// Run the migrations
//
// Varias imagenes por producto (MID_JOBSY#76): lista JSON ordenada, la
// primera es la principal (= imagen_url). La imagen_url actual pasa a ser la
// primera. Idempotente.
func (m *ImagenesProducto_20261204_040000) Up() {
	m.SQL(`ALTER TABLE tienda.productos ADD COLUMN IF NOT EXISTS imagenes text NOT NULL DEFAULT '[]';
UPDATE tienda.productos SET imagenes = json_build_array(imagen_url)::text
	WHERE imagenes IN ('', '[]') AND COALESCE(imagen_url, '') <> '';`)
}

// Reverse the migrations
func (m *ImagenesProducto_20261204_040000) Down() {
	m.SQL(`ALTER TABLE tienda.productos DROP COLUMN IF EXISTS imagenes;`)
}
