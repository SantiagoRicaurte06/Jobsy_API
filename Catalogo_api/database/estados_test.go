package database

import (
	"os"
	"regexp"
	"strings"
	"testing"
)

var parejaEstado = regexp.MustCompile(`\('([a-z_]+)',\s*'([a-z_]+)',\s*'[^']*'\)`)

// estadosDe devuelve las parejas (contexto, nombre) del INSERT INTO catalogo.estados de un archivo.
func estadosDe(t *testing.T, ruta string) map[string]bool {
	t.Helper()
	b, err := os.ReadFile(ruta)
	if err != nil {
		t.Fatal(err)
	}
	s := string(b)
	if i := strings.Index(s, "Down()"); i >= 0 {
		s = s[:i]
	}
	m := map[string]bool{}
	for _, sentencia := range strings.Split(s, "INSERT INTO ")[1:] {
		if !strings.HasPrefix(sentencia, "catalogo.estados") {
			continue
		}
		for _, p := range parejaEstado.FindAllStringSubmatch(sentencia, -1) {
			m[p[1]+"/"+p[2]] = true
		}
	}
	return m
}

// Toda base, se cree por initdb o por migraciones, debe tener el catalogo completo de estados.
func TestEstadosCoincidenEnInitdbYMigraciones(t *testing.T) {
	fuente := estadosDe(t, "migrations/20260520_221642_estados.go")
	if len(fuente) != 39 {
		t.Fatalf("la migracion fuente tiene %d estados, se esperaban 39", len(fuente))
	}
	for _, ruta := range []string{
		"../../deploy/initdb/01_jobsy_catalogos.sql",
		"../../deploy/initdb/08_estados_completos.sql",
		"migrations/20261202_000000_estados_completos.go",
	} {
		otro := estadosDe(t, ruta)
		for e := range fuente {
			if !otro[e] {
				t.Errorf("%s: falta el estado %s", ruta, e)
			}
		}
		for e := range otro {
			if !fuente[e] {
				t.Errorf("%s: estado %s que no esta en la migracion fuente", ruta, e)
			}
		}
	}
}
