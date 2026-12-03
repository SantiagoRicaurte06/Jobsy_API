package models

import (
	"time"

	"github.com/beego/beego/v2/client/orm"
)

// ReporteHistorial es un cambio de estado de un reporte: quien, cuando y por
// que (MID#64). Solo se inserta y se consulta.
type ReporteHistorial struct {
	Id             int       `orm:"column(id_reporte_historial);pk;auto"`
	IdReportes     int       `orm:"column(id_reportes)"`
	EstadoAnterior string    `orm:"column(estado_anterior)"`
	EstadoNuevo    string    `orm:"column(estado_nuevo)"`
	IdActor        int       `orm:"column(id_actor)"`
	Motivo         string    `orm:"column(motivo)"`
	CreadoEn       time.Time `orm:"column(creado_en);type(timestamp without time zone);auto_now_add"`
}

func (t *ReporteHistorial) TableName() string {
	return "reporte_historial"
}

func init() {
	orm.RegisterModel(new(ReporteHistorial))
}

// AddReporteHistorial inserta una fila y devuelve su id.
func AddReporteHistorial(m *ReporteHistorial) (int64, error) {
	m.Id = 0 // el id lo pone la base, nunca el cliente
	return orm.NewOrm().Insert(m)
}

// GetReporteHistorial lista los cambios de un reporte, del mas antiguo al mas
// reciente.
func GetReporteHistorial(idReporte int) ([]ReporteHistorial, error) {
	var l []ReporteHistorial
	_, err := orm.NewOrm().QueryTable(new(ReporteHistorial)).Filter("IdReportes", idReporte).
		OrderBy("Id").Limit(500).All(&l)
	return l, err
}
