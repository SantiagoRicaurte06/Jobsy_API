// @APIVersion 1.0.0
// @Title beego Test API
// @Description beego has a very cool tools to autogenerate documents for your API
// @Contact astaxie@gmail.com
// @TermsOfServiceUrl http://beego.me/
// @License Apache 2.0
// @LicenseUrl http://www.apache.org/licenses/LICENSE-2.0.html
package routers

import (
	"Soporte_API/controllers"

	beego "github.com/beego/beego/v2/server/web"
)

func init() {
	ns := beego.NewNamespace("/v1",

		beego.NSNamespace("/reportes",
			beego.NSInclude(
				&controllers.ReportesController{},
			),
		),

		beego.NSNamespace("/reporte_mensajes",
			beego.NSInclude(
				&controllers.ReporteMensajesController{},
			),
		),

		// Solo insertar y listar: el historial de un reporte no se edita (MID#64).
		beego.NSRouter("/reporte_historial", &controllers.ReporteHistorialController{}, "post:Post;get:GetAll"),

		// Ajustes globales por clave (MID_JOBSY#77).
		beego.NSRouter("/configuracion/:clave", &controllers.ConfiguracionController{}, "get:GetOne;put:Put"),

		// Solo insertar y listar: la bitacora no se edita ni se borra.
		beego.NSRouter("/auditoria", &controllers.AuditoriaController{}, "post:Post;get:GetAll"),
	)
	beego.AddNamespace(ns)
}
