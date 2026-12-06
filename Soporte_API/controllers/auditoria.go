package controllers

import (
	"Soporte_API/models"
	"encoding/json"
	"strings"
	"time"

	"github.com/beego/beego/v2/core/logs"
	beego "github.com/beego/beego/v2/server/web"
)

// AuditoriaController expone la bitacora solo para insertar y listar: no hay
// Put ni Delete a proposito, la bitacora sirve de prueba.
type AuditoriaController struct {
	beego.Controller
}

// filtrosAuditoria son los campos por los que se puede filtrar con ?query=.
var filtrosAuditoria = map[string]bool{
	"IdUsuarios": true, "Accion": true, "Ip": true, "Dispositivo": true, "PeticionId": true, "Metodo": true, "Rol": true,
}

// Post inserta una fila. POST /v1/auditoria
func (c *AuditoriaController) Post() {
	var v models.Auditoria
	if err := json.Unmarshal(c.Ctx.Input.RequestBody, &v); err != nil || v.Accion == "" {
		c.Data["json"] = map[string]interface{}{"success": false, "status": 400, "message": "Error en el servicio Post: informacion invalidad verifique el body"}
		c.ServeJSON()
		return
	}
	if _, err := models.AddAuditoria(&v); err != nil {
		logs.Error(err)
		c.Data["json"] = map[string]interface{}{"success": false, "status": 400, "message": "Error en el servicio Post: informacion invalidad verifique el body"}
	} else {
		c.Ctx.Output.SetStatus(201)
		c.Data["json"] = map[string]interface{}{"success": true, "status": 201, "message": "Post exitoso", "data": v}
	}
	c.ServeJSON()
}

// GetAll lista filas. GET /v1/auditoria?query=Accion:x,IdUsuarios:3&desde=RFC3339&hasta=RFC3339&resultado=4xx&limit=50&offset=0
// Con &contar=true devuelve solo el total del filtro (MID_JOBSY#90).
func (c *AuditoriaController) GetAll() {
	responderError := func(msg string) {
		c.Data["json"] = map[string]interface{}{"success": false, "status": 400, "message": msg, "data": nil}
		c.ServeJSON()
	}
	query := map[string]string{}
	if v := c.GetString("query"); v != "" {
		for _, cond := range strings.Split(v, ",") {
			kv := strings.SplitN(cond, ":", 2)
			if len(kv) != 2 || !filtrosAuditoria[kv[0]] {
				responderError("Error: invalid query key/value pair")
				return
			}
			query[kv[0]] = kv[1]
		}
	}
	var desde, hasta *time.Time
	for clave, destino := range map[string]**time.Time{"desde": &desde, "hasta": &hasta} {
		if v := c.GetString(clave); v != "" {
			t, err := time.Parse(time.RFC3339, v)
			if err != nil {
				responderError("Error: " + clave + " debe ser RFC3339")
				return
			}
			t = t.UTC()
			*destino = &t
		}
	}
	f := models.FiltroAuditoria{Query: query, Desde: desde, Hasta: hasta}
	if v := c.GetString("resultado"); v != "" {
		if len(v) != 3 || !strings.HasSuffix(v, "xx") || v[0] < '1' || v[0] > '5' {
			responderError("Error: resultado debe ser 1xx a 5xx")
			return
		}
		f.Familia = int(v[0] - '0')
	}
	if contar, _ := c.GetBool("contar"); contar {
		n, err := models.ContarAuditoria(f)
		if err != nil {
			logs.Error(err)
			c.Data["json"] = map[string]interface{}{"success": false, "status": 500, "message": "Error en el servicio GetAll", "data": nil}
		} else {
			c.Data["json"] = map[string]interface{}{"success": true, "status": 200, "message": "Consulta exitosa", "data": n}
		}
		c.ServeJSON()
		return
	}
	limit, err := c.GetInt64("limit", 50)
	if err != nil || limit < 1 || limit > 500 {
		limit = 50
	}
	offset, err := c.GetInt64("offset", 0)
	if err != nil || offset < 0 {
		offset = 0
	}

	l, err := models.GetAllAuditoria(f, offset, limit)
	if err != nil {
		logs.Error(err)
		c.Data["json"] = map[string]interface{}{"success": false, "status": 500, "message": "Error en el servicio GetAll", "data": nil}
	} else {
		if l == nil {
			l = []models.Auditoria{}
		}
		c.Data["json"] = map[string]interface{}{"success": true, "status": 200, "message": "Consulta exitosa", "data": l}
	}
	c.ServeJSON()
}
