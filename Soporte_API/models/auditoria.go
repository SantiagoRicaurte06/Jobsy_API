package models

import (
	"time"

	"github.com/beego/beego/v2/client/orm"
)

// Auditoria es una fila de la bitacora. Solo se inserta y se consulta: la
// tabla tiene un trigger que rechaza UPDATE y DELETE.
type Auditoria struct {
	Id            int64     `orm:"column(id_auditoria);pk;auto"`
	CreadoEn      time.Time `orm:"column(creado_en);type(timestamp without time zone);auto_now_add"`
	IdUsuarios    *int      `orm:"column(id_usuarios);null"`
	Accion        string    `orm:"column(accion)"`
	Metodo        string    `orm:"column(metodo)"`
	Ruta          string    `orm:"column(ruta)"`
	Estado        int       `orm:"column(estado)"`
	Ip            string    `orm:"column(ip)"`
	AgenteUsuario string    `orm:"column(agente_usuario)"`
	Dispositivo   string    `orm:"column(dispositivo)"`
	PeticionId    string    `orm:"column(peticion_id)"`
	Detalle       string    `orm:"column(detalle)"`
}

func (t *Auditoria) TableName() string {
	return "auditoria"
}

func init() {
	orm.RegisterModel(new(Auditoria))
}

// AddAuditoria inserta una fila y devuelve su id.
func AddAuditoria(m *Auditoria) (int64, error) {
	m.Id = 0 // el id lo pone la base, nunca el cliente
	return orm.NewOrm().Insert(m)
}

// GetAllAuditoria lista filas filtrando por igualdad (query) y por rango de
// fecha (desde/hasta, inclusive), de la mas reciente a la mas antigua.
func GetAllAuditoria(query map[string]string, desde, hasta *time.Time, offset, limit int64) ([]Auditoria, error) {
	qs := orm.NewOrm().QueryTable(new(Auditoria))
	for k, v := range query {
		qs = qs.Filter(k, v)
	}
	if desde != nil {
		qs = qs.Filter("CreadoEn__gte", *desde)
	}
	if hasta != nil {
		qs = qs.Filter("CreadoEn__lte", *hasta)
	}
	var l []Auditoria
	_, err := qs.OrderBy("-Id").Limit(limit, offset).All(&l)
	return l, err
}
