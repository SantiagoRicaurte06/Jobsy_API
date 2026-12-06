#!/usr/bin/env python3
"""Recorridos de punta a punta contra el MID con las 7 APIs y PostgreSQL (Jobsy_API#24).

Requiere una base con la demo cargada (deploy/demo) y credenciales sembradas
con MID_JOBSY/cmd/sembrar-credenciales -password <clave>. Solo biblioteca estandar.

  python3 recorridos.py --mid http://localhost:9090 --clave <clave>
  python3 recorridos.py ... --solo-persistencia   # tras reiniciar los servicios

Cada paso imprime OK/FALLA. Al final guarda en recorridos-estado.json los ids
creados, para comprobar despues de reiniciar que siguen ahi. Sale con 1 si algo falla.
"""
import argparse, json, re, sys, time, uuid, urllib.request, urllib.error

ap = argparse.ArgumentParser()
ap.add_argument("--mid", default="http://localhost:9090")
ap.add_argument("--clave", required=True, help="clave de los usuarios demo")
ap.add_argument("--estado", default="recorridos-estado.json")
ap.add_argument("--solo-persistencia", action="store_true")
ap.add_argument("--log-mid", help="log del MID en dev sin SMTP: de ahi se lee el codigo para verificar el correo nuevo (MID#78)")
a = ap.parse_args()
fallos = 0


def pedir(metodo, ruta, cuerpo=None, token=None, cabeceras=None):
    req = urllib.request.Request(a.mid + ruta, method=metodo,
                                 data=None if cuerpo is None else json.dumps(cuerpo).encode())
    req.add_header("Content-Type", "application/json")
    if token:
        req.add_header("Authorization", "Bearer " + token)
    for k, v in (cabeceras or {}).items():
        req.add_header(k, v)
    try:
        with urllib.request.urlopen(req, timeout=15) as r:
            texto = r.read().decode() or "null"
            return r.status, json.loads(texto)
    except urllib.error.HTTPError as e:
        return e.code, e.read().decode()


def paso(nombre, metodo, ruta, cuerpo=None, token=None, espera=(200, 201, 204), **kw):
    global fallos
    estado, datos = pedir(metodo, ruta, cuerpo, token, **kw)
    ok = estado in espera
    fallos += not ok
    print(("OK    " if ok else "FALLA ") + f"{nombre}: {metodo} {ruta} -> {estado}" + ("" if ok else f" {str(datos)[:300]}"))
    if isinstance(datos, dict) and "data" in datos and "success" in datos:
        datos = datos["data"]
    return datos if ok else None


def entrar(correo):
    d = paso("login " + correo, "POST", "/api/usuarios/login", {"usuario": correo, "password": a.clave})
    if not d:
        sys.exit(f"no se pudo entrar como {correo}: ¿credenciales sembradas con --clave?")
    return d["token"]


if a.solo_persistencia:
    previo = json.load(open(a.estado, encoding="utf-8"))
    t = entrar(previo["correo"])
    perfil = paso("perfil tras reinicio", "GET", "/api/usuarios/perfil", token=t)
    carlos = entrar("carlos@jobsy.co")
    contr = paso("contratacion tras reinicio", "GET", f"/api/empleo/contrataciones/{previo['contratacion']}", token=carlos)
    rep = paso("reporte tras reinicio", "GET", f"/api/soporte/reportes/{previo['reporte']}/mensajes", token=entrar("laura@jobsy.co"))
    if rep is not None and not any("soporte" in json.dumps(m) for m in rep):
        print("FALLA la respuesta de soporte no persistio"); fallos += 1
    print("\nResultado:", "TODO OK" if fallos == 0 else f"{fallos} fallo(s)")
    sys.exit(1 if fallos else 0)

sello = uuid.uuid4().hex[:8]

print("== 1. Registro y perfil")
# El MID solo acepta la version vigente de cada documento (Jobsy_Front#128).
vigentes = {v["documento"]: v["version"] for v in paso("versiones legales", "GET", "/api/legal/versiones") or []}
correo = f"recorrido.{sello}@jobsy.co"
paso("registro empleado", "POST", "/api/usuarios/registro",
     {"nombre": "Recorrido", "apellido": "Prueba", "email": correo, "password": a.clave, "rol": "empleado",
      "ciudad": "Bogotá", "modalidades": ["por_horas"], "aniosExperiencia": 3,
      "aceptaciones": [{"documento": d, "version": vigentes.get(d, "")} for d in ("terminos_usuarios", "tratamiento_datos", "autorizacion_perfil", "referencias_consentidas")]})
t_nuevo = entrar(correo)


def codigo_de(correo):
    """Ultimo codigo de verificacion que el MID dejo en su log para ese correo."""
    for _ in range(20):
        for linea in reversed(open(a.log_mid, encoding="utf-8", errors="replace").read().splitlines()):
            if '"para":"%s"' % correo in linea and "Verifica tu correo" in linea:
                m = re.search(r"es: (\d{6})", linea)
                if m:
                    return m.group(1)
        time.sleep(0.5)
    return None


if a.log_mid:
    cod = codigo_de(correo)
    if cod:
        paso("verificar correo", "POST", "/api/usuarios/verificacion/confirmar", {"codigo": cod}, token=t_nuevo)
    else:
        print("FALLA no aparecio el codigo de verificacion en", a.log_mid); fallos += 1
perfil = paso("perfil propio", "GET", "/api/usuarios/perfil", token=t_nuevo)
paso("editar perfil", "PUT", "/api/usuarios/perfil", {"nombre": "Recorrido", "apellido": "Editado", "telefono": "3001234567", "ciudad": "Cali"}, token=t_nuevo)
p2 = paso("perfil editado", "GET", "/api/usuarios/perfil", token=t_nuevo)
if p2 and p2.get("ciudad") != "Cali":
    print("FALLA el cambio de ciudad no persistio"); fallos += 1

print("== 2. Oferta, postulacion y contratacion")
t_carlos = entrar("carlos@jobsy.co")
oferta = paso("crear oferta", "POST", "/api/empleo/ofertas",
              {"titulo": f"Aseo recorrido {sello}", "descripcion": "Prueba de recorrido", "tamano": "mediano",
               "precioHora": 20000, "periodoPago": "hora", "moneda": "COP", "horario": "Lun · 08:00 a 12:00",
               "direccion": "Calle 1 # 2-3", "ciudad": "Bogotá", "modalidad": "por_horas", "etiquetas": []}, token=t_carlos)
post = oferta and paso("postularse", "POST", "/api/empleo/postulaciones",
                       {"jobId": oferta["id"], "mensaje": "Tengo experiencia en aseo de apartamentos."}, token=t_nuevo)
# Aceptar es contratar: el MID no deja pasar a "aceptada" sin contratacion.
post and paso("revisar postulacion", "PUT", f"/api/empleo/postulaciones/{post['id']}/estado", {"estado": "en_revision"}, token=t_carlos)
manana = time.strftime("%Y-%m-%d", time.localtime(time.time() + 3 * 86400))
contr = post and paso("contratar", "POST", "/api/empleo/contrataciones",
                      {"postulacionId": post["id"], "direccion": "Calle 1 # 2-3", "fechaInicio": manana,
                       "horaInicio": "08:00", "duracionHoras": 4, "tarifa": 20000}, token=t_carlos)
contr and paso("ver contratacion (empleado)", "GET", f"/api/empleo/contrataciones/{contr['id']}", token=t_nuevo)

print("== 3. Compra y reembolso demo")
t_laura = entrar("laura@jobsy.co")
productos = paso("catalogo", "GET", "/api/tienda/productos")
lista = productos.get("items", productos) if isinstance(productos, dict) else (productos or [])
prod = next((p for p in lista if p.get("stock", 1) > 0), None)
pedido = prod and paso("checkout tarjeta", "POST", "/api/tienda/pedidos",
                       {"items": [{"product": {"id": prod["id"]}, "cantidad": 1}], "metodoPago": "tarjeta",
                        "titular": "Laura Martinez", "ultimos4": "4242",
                        "entrega": {"nombre": "Laura Martinez", "telefono": "3001112233", "direccion": "Cra 1 # 2-3", "ciudad": "Medellín"}},
                       token=t_laura, cabeceras={"Idempotency-Key": "recorrido-" + sello})
# Con tarjeta la pasarela demo aprueba en el mismo checkout; PSE pasaria
# por /api/tienda/pagos/:id/demo.
if pedido and pedido.get("estado") not in ("pagado", "procesando"):
    print(f"FALLA el pedido con tarjeta demo deberia quedar pagado: {pedido.get('estado')}"); fallos += 1
t_admin = entrar("admin@jobsy.co")
pedido and paso("reembolsar (admin)", "POST", f"/api/tienda/admin/pedidos/{pedido['id']}/reembolsar",
                {"motivo": "Prueba de recorrido"}, token=t_admin)
mios = paso("mis pedidos", "GET", "/api/tienda/pedidos/mios", token=t_laura)
if pedido and mios is not None:
    lst = mios.get("items", mios) if isinstance(mios, dict) else mios
    est = next((x.get("estado") for x in lst if str(x.get("id")) == str(pedido["id"])), None)
    if est != "reembolsado":
        print(f"FALLA el pedido reembolsado figura como {est}"); fallos += 1

print("== 4. Reporte y respuesta")
rep = paso("crear reporte", "POST", "/api/soporte/reportes",
           {"tipo": "tecnico", "asunto": f"Recorrido {sello}", "descripcion": "No carga la foto de perfil en el recorrido."}, token=t_laura)
rep and paso("responder (admin)", "POST", f"/api/soporte/admin/reportes/{rep['id']}/mensajes", {"texto": "Revisado, ya quedo."}, token=t_admin)
rep and paso("resolver (admin)", "PUT", f"/api/soporte/admin/reportes/{rep['id']}/estado", {"estado": "resuelto"}, token=t_admin)
hilo = rep and paso("hilo del usuario", "GET", f"/api/soporte/reportes/{rep['id']}/mensajes", token=t_laura)
hist = rep and paso("historial del usuario", "GET", f"/api/soporte/reportes/{rep['id']}/historial", token=t_laura)
if hist is not None and not any(h.get("a") == "resuelto" for h in hist):
    print("FALLA el historial no registra el paso a resuelto"); fallos += 1

if contr and rep:
    json.dump({"correo": correo, "contratacion": contr["id"], "reporte": rep["id"]}, open(a.estado, "w", encoding="utf-8"))
print("\nResultado:", "TODO OK" if fallos == 0 else f"{fallos} fallo(s)")
sys.exit(1 if fallos else 0)
