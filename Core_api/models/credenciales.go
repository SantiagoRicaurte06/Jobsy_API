package models

import (
	"errors"
	"fmt"
	"reflect"
	"strings"
	"time"

	"github.com/beego/beego/v2/client/orm"
)

type Credenciales struct {
	Id               int        `orm:"column(id_credenciales);pk;auto"`
	IdUsuarios       *Usuarios  `orm:"column(id_usuarios);rel(fk)"`
	PasswordHash     string     `orm:"column(password_hash)"`
	Salt             *string    `orm:"column(salt);null"`
	DobleFactor      bool       `orm:"column(doble_factor)"`
	TokenReset       *string    `orm:"column(token_reset);null"`
	TokenExpiraEn    *time.Time `orm:"column(token_expira_en);type(timestamp without time zone);null"`
	UltimoLogin      *time.Time `orm:"column(ultimo_login);type(timestamp without time zone);null"`
	IntentosFallidos int        `orm:"column(intentos_fallidos)"`
	Bloqueado        bool       `orm:"column(bloqueado)"`
	Activo           bool       `orm:"column(activo)"`
	// VersionSesion la firma el MID en el token; subirla revoca las sesiones abiertas.
	VersionSesion int `orm:"column(version_sesion)"`
	// CodigosRecuperacion son los SHA-256 de los codigos de un solo uso del
	// doble factor, separados por comas (Front#110).
	CodigosRecuperacion string    `orm:"column(codigos_recuperacion)"`
	// Verificacion del correo (MID_JOBSY#78). CorreoVerificadoEn nulo = sin verificar.
	CorreoVerificadoEn *time.Time `orm:"column(correo_verificado_en);type(timestamp without time zone);null"`
	CodigoVerificacion string     `orm:"column(codigo_verificacion)"`
	CodigoExpiraEn     *time.Time `orm:"column(codigo_expira_en);type(timestamp without time zone);null"`
	CodigoIntentos     int        `orm:"column(codigo_intentos)"`
	CodigoEnviadoEn    *time.Time `orm:"column(codigo_enviado_en);type(timestamp without time zone);null"`
	CodigoEnvios       int        `orm:"column(codigo_envios)"`
	CreadoEn            time.Time `orm:"column(creado_en);type(timestamp without time zone);auto_now_add"`
	ActualizadoEn       time.Time `orm:"column(actualizado_en);type(timestamp without time zone);auto_now"`
}

func (t *Credenciales) TableName() string {
	return "credenciales"
}

func init() {
	orm.RegisterModel(new(Credenciales))
}

// AddCredenciales insert a new Credenciales into database and returns
// last inserted Id on success.
func AddCredenciales(m *Credenciales) (id int64, err error) {
	o := orm.NewOrm()
	id, err = o.Insert(m)
	return
}

// GetCredencialesById retrieves Credenciales by Id. Returns error if
// Id doesn't exist
func GetCredencialesById(id int) (v *Credenciales, err error) {
	o := orm.NewOrm()
	v = &Credenciales{Id: id}
	if err = o.Read(v); err == nil {
		o.LoadRelated(v, "IdUsuarios")
		return v, nil
	}
	return nil, err
}

// GetAllCredenciales retrieves all Credenciales matches certain condition. Returns empty list if
// no records exist
func GetAllCredenciales(query map[string]string, fields []string, sortby []string, order []string,
	offset int64, limit int64) (ml []interface{}, err error) {
	o := orm.NewOrm()
	qs := o.QueryTable(new(Credenciales)).RelatedSel()
	// query k=v
	for k, v := range query {
		// rewrite dot-notation to Object__Attribute
		k = strings.Replace(k, ".", "__", -1)
		if strings.Contains(k, "isnull") {
			qs = qs.Filter(k, (v == "true" || v == "1"))
		} else {
			qs = qs.Filter(k, v)
		}
	}
	// order by:
	var sortFields []string
	if len(sortby) != 0 {
		if len(sortby) == len(order) {
			// 1) for each sort field, there is an associated order
			for i, v := range sortby {
				orderby := ""
				if order[i] == "desc" {
					orderby = "-" + v
				} else if order[i] == "asc" {
					orderby = v
				} else {
					return nil, errors.New("Error: Invalid order. Must be either [asc|desc]")
				}
				sortFields = append(sortFields, orderby)
			}
			qs = qs.OrderBy(sortFields...)
		} else if len(sortby) != len(order) && len(order) == 1 {
			// 2) there is exactly one order, all the sorted fields will be sorted by this order
			for _, v := range sortby {
				orderby := ""
				if order[0] == "desc" {
					orderby = "-" + v
				} else if order[0] == "asc" {
					orderby = v
				} else {
					return nil, errors.New("Error: Invalid order. Must be either [asc|desc]")
				}
				sortFields = append(sortFields, orderby)
			}
		} else if len(sortby) != len(order) && len(order) != 1 {
			return nil, errors.New("Error: 'sortby', 'order' sizes mismatch or 'order' size is not 1")
		}
	} else {
		if len(order) != 0 {
			return nil, errors.New("Error: unused 'order' fields")
		}
	}

	var l []Credenciales
	qs = qs.OrderBy(sortFields...)
	if _, err = qs.Limit(limit, offset).All(&l, fields...); err == nil {
		if len(fields) == 0 {
			for _, v := range l {
				ml = append(ml, v)
			}
		} else {
			// trim unused fields
			for _, v := range l {
				m := make(map[string]interface{})
				val := reflect.ValueOf(v)
				for _, fname := range fields {
					m[fname] = val.FieldByName(fname).Interface()
				}
				ml = append(ml, m)
			}
		}
		return ml, nil
	}
	return nil, err
}

// UpdateCredenciales updates Credenciales by Id and returns error if
// the record to be updated doesn't exist
func UpdateCredencialesById(m *Credenciales) (err error) {
	o := orm.NewOrm()
	v := Credenciales{Id: m.Id}
	// ascertain id exists in the database
	if err = o.Read(&v); err == nil {
		var num int64
		if num, err = o.Update(m); err == nil {
			fmt.Println("Number of records updated in database:", num)
		}
	}
	return
}

// DeleteCredenciales deletes Credenciales by Id and returns error if
// the record to be deleted doesn't exist
func DeleteCredenciales(id int) (err error) {
	o := orm.NewOrm()
	v := Credenciales{Id: id}
	// ascertain id exists in the database
	if err = o.Read(&v); err == nil {
		var num int64
		if num, err = o.Delete(&Credenciales{Id: id}); err == nil {
			fmt.Println("Number of records deleted in database:", num)
		}
	}
	return
}
