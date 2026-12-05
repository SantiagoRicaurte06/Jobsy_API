package controllers

import (
	"Soporte_API/models"
	"encoding/json"
	"errors"

	"github.com/beego/beego/v2/client/orm"
	"github.com/beego/beego/v2/core/logs"
	beego "github.com/beego/beego/v2/server/web"
)

// ConfiguracionController lee y fija ajustes globales por clave (MID_JOBSY#77).
type ConfiguracionController struct {
	beego.Controller
}

// GetOne GET /v1/configuracion/:clave
func (c *ConfiguracionController) GetOne() {
	v, err := models.GetConfiguracion(c.Ctx.Input.Param(":clave"))
	switch {
	case errors.Is(err, orm.ErrNoRows):
		c.Ctx.Output.SetStatus(404)
		c.Data["json"] = map[string]interface{}{"success": false, "status": 404, "message": "Clave no encontrada", "data": nil}
	case err != nil:
		logs.Error(err)
		c.Data["json"] = map[string]interface{}{"success": false, "status": 500, "message": "Error en el servicio GetOne", "data": nil}
	default:
		c.Data["json"] = map[string]interface{}{"success": true, "status": 200, "message": "Consulta exitosa", "data": v}
	}
	c.ServeJSON()
}

// Put PUT /v1/configuracion/:clave con {"Valor": "..."}: crea o reemplaza.
func (c *ConfiguracionController) Put() {
	var v models.Configuracion
	if err := json.Unmarshal(c.Ctx.Input.RequestBody, &v); err != nil {
		c.Data["json"] = map[string]interface{}{"success": false, "status": 400, "message": "Error en el servicio Put: informacion invalidad verifique el body"}
		c.ServeJSON()
		return
	}
	g, err := models.FijarConfiguracion(c.Ctx.Input.Param(":clave"), v.Valor)
	if err != nil {
		logs.Error(err)
		c.Data["json"] = map[string]interface{}{"success": false, "status": 400, "message": "Error en el servicio Put", "data": nil}
	} else {
		c.Data["json"] = map[string]interface{}{"success": true, "status": 200, "message": "Actualizacion exitosa", "data": g}
	}
	c.ServeJSON()
}
