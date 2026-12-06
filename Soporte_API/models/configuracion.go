package models

import (
	"time"

	"github.com/beego/beego/v2/client/orm"
)

// Configuracion es un ajuste global del sistema (clave/valor), p. ej. el
// correo que recibe el formulario de contacto (MID_JOBSY#77). Lo edita el
// admin por el MID, que audita cada cambio.
type Configuracion struct {
	Clave         string    `orm:"column(clave);pk"`
	Valor         string    `orm:"column(valor)"`
	ActualizadoEn time.Time `orm:"column(actualizado_en);type(timestamp without time zone);auto_now"`
}

func (t *Configuracion) TableName() string {
	return "configuracion"
}

func init() {
	orm.RegisterModel(new(Configuracion))
}

// GetConfiguracion devuelve el ajuste o orm.ErrNoRows si no existe.
func GetConfiguracion(clave string) (*Configuracion, error) {
	v := &Configuracion{Clave: clave}
	if err := orm.NewOrm().Read(v); err != nil {
		return nil, err
	}
	return v, nil
}

// FijarConfiguracion crea o reemplaza el valor de una clave.
func FijarConfiguracion(clave, valor string) (*Configuracion, error) {
	o := orm.NewOrm()
	v := &Configuracion{Clave: clave, Valor: valor}
	if _, err := o.InsertOrUpdate(v, "clave"); err != nil {
		return nil, err
	}
	return v, nil
}
