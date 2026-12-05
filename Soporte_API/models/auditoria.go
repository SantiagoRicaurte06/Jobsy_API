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
	// Rol con que actuo el usuario (MID_JOBSY#90); nil en visitantes y filas viejas.
	Rol *string `orm:"column(rol);null"`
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
// FiltroAuditoria: igualdades de ?query, rango de fechas y familia de
// resultado (2 = 2xx, 4 = 4xx...; 0 = todas).
type FiltroAuditoria struct {
	Query        map[string]string
	Desde, Hasta *time.Time
	Familia      int
}

func (f FiltroAuditoria) consulta() orm.QuerySeter {
	qs := orm.NewOrm().QueryTable(new(Auditoria))
	for k, v := range f.Query {
		qs = qs.Filter(k, v)
	}
	if f.Desde != nil {
		qs = qs.Filter("CreadoEn__gte", *f.Desde)
	}
	if f.Hasta != nil {
		qs = qs.Filter("CreadoEn__lte", *f.Hasta)
	}
	if f.Familia > 0 {
		qs = qs.Filter("Estado__gte", f.Familia*100).Filter("Estado__lt", (f.Familia+1)*100)
	}
	return qs
}

// ContarAuditoria da el total real de filas del filtro (MID_JOBSY#90).
func ContarAuditoria(f FiltroAuditoria) (int64, error) {
	return f.consulta().Count()
}

func GetAllAuditoria(f FiltroAuditoria, offset, limit int64) ([]Auditoria, error) {
	qs := f.consulta()
	var l []Auditoria
	_, err := qs.OrderBy("-Id").Limit(limit, offset).All(&l)
	return l, err
}
