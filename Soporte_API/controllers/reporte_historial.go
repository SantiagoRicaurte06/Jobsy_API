package controllers

import (
	"Soporte_API/models"
	"encoding/json"
	"strconv"
	"strings"

	"github.com/beego/beego/v2/core/logs"
	beego "github.com/beego/beego/v2/server/web"
)

// ReporteHistorialController expone el historial de estados de los reportes
// solo para insertar y listar: un cambio registrado no se edita (MID#64).
type ReporteHistorialController struct {
	beego.Controller
}

// Post inserta un cambio. POST /v1/reporte_historial
func (c *ReporteHistorialController) Post() {
	var v models.ReporteHistorial
	if err := json.Unmarshal(c.Ctx.Input.RequestBody, &v); err != nil || v.IdReportes == 0 || v.EstadoNuevo == "" || v.IdActor == 0 {
		c.Data["json"] = map[string]interface{}{"success": false, "status": 400, "message": "Error en el servicio Post: informacion invalidad verifique el body"}
		c.ServeJSON()
		return
	}
	if _, err := models.AddReporteHistorial(&v); err != nil {
		logs.Error(err)
		c.Data["json"] = map[string]interface{}{"success": false, "status": 400, "message": "Error en el servicio Post: informacion invalidad verifique el body"}
	} else {
		c.Ctx.Output.SetStatus(201)
		c.Data["json"] = map[string]interface{}{"success": true, "status": 201, "message": "Post exitoso", "data": v}
	}
	c.ServeJSON()
}

// GetAll lista los cambios de un reporte. GET /v1/reporte_historial?query=IdReportes:5
func (c *ReporteHistorialController) GetAll() {
	clave, valor, _ := strings.Cut(c.GetString("query"), ":")
	id, err := strconv.Atoi(valor)
	if clave != "IdReportes" || err != nil {
		c.Data["json"] = map[string]interface{}{"success": false, "status": 400, "message": "Error: query debe ser IdReportes:<id>", "data": nil}
		c.ServeJSON()
		return
	}
	l, err := models.GetReporteHistorial(id)
	if err != nil {
		logs.Error(err)
		c.Data["json"] = map[string]interface{}{"success": false, "status": 500, "message": "Error en el servicio GetAll", "data": nil}
	} else {
		if l == nil {
			l = []models.ReporteHistorial{}
		}
		c.Data["json"] = map[string]interface{}{"success": true, "status": 200, "message": "Consulta exitosa", "data": l}
	}
	c.ServeJSON()
}
