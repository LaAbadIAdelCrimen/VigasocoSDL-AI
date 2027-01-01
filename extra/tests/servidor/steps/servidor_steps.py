import asyncio
import json
import os
import re

from behave import given, when, then
from fastmcp import Client

CONTROLES = {"nada": None, "avanzar": 0}
REINICIAR = 22  # atajo de desarrollo de la librería; el servidor no lo deja pasar


def pregunta(context, que, *args):
	"""Habla con el servidor con el protocolo MCP, como lo haría una IA."""
	async def habla():
		async with Client(context.mcp) as c:
			return await getattr(c, que)(*args)
	return asyncio.run(habla())


def llama(context, herramienta, **args):
	context.r = json.loads(pregunta(context, "call_tool", herramienta, args)[0].text)
	return context.r


def da_paso(context, control):
	lista = [0] * 70
	if CONTROLES[control] is not None:
		lista[CONTROLES[control]] = 1
	return llama(context, "step", controles=lista)


def igual(real, esperado):
	assert real == esperado, f"esperaba {esperado!r} y ha llegado {real!r}"


@given('una partida recien iniciada')
def partida_nueva(context):
	context.servidor.libAbadIA.step([int(i == REINICIAR) for i in range(70)])


@given('que Guillermo acaba de morir')
def muere(context):
	carga(context, "antes-de-morir")
	igual(context.r, {"cargada": "antes-de-morir"})
	llama(context, "pulsar", tecla="arriba", veces=12)
	igual(context.r.get("motivo"), "fin_partida")


@given('una partida guardada "{nombre}" ya terminada')
def guarda_terminada(context, nombre):
	with open(os.path.join(context.partidas, "antes-de-morir.save"), encoding="latin-1") as f:
		datos = f.read()
	terminada = re.sub(r"(?m)^(\s*)0(\s*// haFracasado)", r"\g<1>1\2", datos)
	assert terminada != datos
	with open(os.path.join(context.partidas, nombre + ".save"), "w", encoding="latin-1") as f:
		f.write(terminada)


@when('cargo la partida "{nombre}"')
def carga(context, nombre):
	llama(context, "cargar_partida", nombre=nombre)


@when('guardo la partida "{nombre}"')
def guarda(context, nombre):
	llama(context, "guardar_partida", nombre=nombre)


@when('pulso "{tecla}" {veces:d} veces')
def pulsa(context, tecla, veces):
	llama(context, "pulsar", tecla=tecla, veces=veces)


@when('doy {veces:d} pasos con "{control}"')
def pasos(context, veces, control):
	for _ in range(veces):
		da_paso(context, control)


@when('recuerdo el resultado')
def recuerda(context):
	context.antes = context.r


@then('el resultado es el mismo')
def mismo(context):
	igual(context.r, context.antes)


@then('"{campo}" es {valor}')
def campo_es(context, campo, valor):
	assert campo in context.r, f"falta {campo}"
	igual(json.dumps(context.r[campo], ensure_ascii=False), valor)



@then('el error dice "{texto}"')
def error(context, texto):
	assert texto in context.r.get("error", ""), context.r


@then('no existe la partida "{nombre}"')
def no_existe(context, nombre):
	assert not os.path.exists(os.path.join(context.partidas, nombre + ".save"))


@then('los campos son exactamente')
def campos(context):
	igual(sorted(context.r), sorted(fila["campo"] for fila in context.table))


@then('la descripcion de "{herramienta}" explica')
def explica(context, herramienta):
	texto = next(t.description for t in pregunta(context, "list_tools") if t.name == herramienta)
	faltan = [fila["texto"] for fila in context.table if fila["texto"] not in texto]
	assert not faltan, f"no explica {faltan}"


@then('la descripcion de "{herramienta}" explica cada campo devuelto')
def explica_todo(context, herramienta):
	texto = next(t.description for t in pregunta(context, "list_tools") if t.name == herramienta)
	faltan = [campo for campo in context.r if campo not in texto]
	assert not faltan, f"no explica {faltan}"


@then('ninguna herramienta nombra "{palabra}"')
def no_nombra(context, palabra):
	for t in pregunta(context, "list_tools"):
		assert palabra not in t.description + json.dumps(t.inputSchema), t.name


@when('doy un paso con cada uno de los 70 controles')
def todos(context):
	for control in range(70):
		llama(context, "step", controles=[int(i == control) for i in range(70)])


@then('la tecla "{tecla}" pulsa los controles "{controles}"')
def llegan(context, tecla, controles):
	"""Mira lo que recibe la librería, no lo que dice el servidor."""
	abadia, recibido = context.servidor.libAbadIA, []
	original = abadia.step
	abadia.step = lambda lista: recibido.append([i for i, c in enumerate(lista) if c]) or original(lista)
	try:
		llama(context, "pulsar", tecla=tecla, veces=1)
	finally:
		abadia.step = original
	igual(recibido, [json.loads("[" + controles.strip("-") + "]")])


@then('las instrucciones del servidor explican')
def instrucciones(context):
	faltan = [fila["texto"] for fila in context.table if fila["texto"] not in context.mcp.instructions]
	assert not faltan, f"faltan {faltan}"


@given('una sala a oscuras {lampara} lampara')
def a_oscuras(context, lampara):
	carga(context, "a-oscuras")
	# el servidor recibe el estado de la libreria: aqui se le quita la lampara a Adso antes de recortarlo
	original = context.servidor.libAbadIA.step

	def paso(controles):
		estado = original(controles)
		for p in estado["Personajes"]:
			if p["nombre"] == "Adso" and lampara == "sin":
				p["objetos"] &= ~1
		context.completo = estado
		return estado
	context.servidor.libAbadIA.step = paso
	context.add_cleanup(setattr, context.servidor.libAbadIA, "step", original)
	da_paso(context, "nada")


def casillas(rejilla):
	assert len(rejilla) == 24 and all(len(fila) == 24 for fila in rejilla), "la rejilla no es de 24x24"
	return [v for fila in rejilla for v in fila]


@then('se ven todas las casillas')
def se_ve_todo(context):
	assert -1 not in casillas(context.r["Rejilla"])


@then('no se ve ninguna casilla')
def no_se_ve_nada(context):
	igual(set(casillas(context.r["Rejilla"])), {-1})


@then('solo se ven las casillas cercanas a Adso')
def se_ve_el_circulo(context):
	vistas, todas = casillas(context.r["Rejilla"]), casillas(context.completo["Rejilla"])
	assert 20 < sum(v != -1 for v in vistas) < 150, vistas
	assert all(v in (-1, real) for v, real in zip(vistas, todas)), "ha cambiado alguna altura"
	g, a = (next(p for p in context.completo["Personajes"] if p["nombre"] == n) for n in ("Guillermo", "Adso"))
	i, j = a["posX"] - (g["posX"] & ~15) + 4, a["posY"] - (g["posY"] & ~15) + 4
	assert context.r["Rejilla"][j][i] != -1, "no se ve la casilla de Adso"


@then('el circulo calculado coincide con la luz de la pantalla')
def circulo_en_pantalla(context):
	oscuridad = context.servidor.oscuridad
	adso = next(p for p in context.completo["Personajes"] if p["nombre"] == "Adso")
	alumbra = oscuridad.circulo(oscuridad.SALAS[context.completo["numPantalla"]], adso)
	pixeles, paleta = context.servidor.libAbadIA.pantalla()
	dentro = [pixeles[y * 640 + x * 8 + 2] for y in range(160) for x in range(80) if alumbra((x, y + 40))]
	luz = sum(any(paleta[3 * p:3 * p + 3]) for p in dentro)
	assert luz > 0.8 * len(dentro), f"{luz} de {len(dentro)}"


@then('los personajes son "{nombres}"')
def personajes(context, nombres):
	igual([p["nombre"] for p in context.r["Personajes"]], nombres.split(", "))


def el(estado, nombre):
	return next((p for p in estado["Personajes"] if p["nombre"] == nombre), None)


def casilla_de(context, quien):
	g, p = el(context.r, "Guillermo"), el(context.completo, quien)
	return context.r["Rejilla"][p["posY"] - (g["posY"] & ~15) + 4][p["posX"] - (g["posX"] & ~15) + 4]


@given('la sala a oscuras "{partida}"')
def sala(context, partida):
	carga(context, partida)
	original = context.servidor.libAbadIA.step

	def paso(controles):
		context.completo = original(controles)
		return context.completo
	context.servidor.libAbadIA.step = paso
	context.add_cleanup(setattr, context.servidor.libAbadIA, "step", original)
	da_paso(context, "nada")
	context.antes = context.r


@when('Guillermo se da la vuelta y manda a Adso por delante')
def manda(context):
	for control in [1, None] * 2 + [2] * 20:
		llama(context, "step", controles=[int(i == control) for i in range(70)])


@when('pasan {pasos:d} pasos sin que Guillermo se vaya')
def pasan(context, pasos):
	for n in range(pasos):  # si no hace nada, la camara del juego se va con otro personaje
		llama(context, "step", controles=[int(i == 1 and n % 25 == 0) for i in range(70)])


@then('Adso esta a mas de {casillas:d} casillas de Guillermo')
def lejos(context, casillas):
	g, a = el(context.completo, "Guillermo"), el(context.completo, "Adso")
	distancia = abs(g["posX"] - a["posX"]) + abs(g["posY"] - a["posY"])
	assert distancia > casillas, distancia


@then('se ve la casilla de Adso y no la de Guillermo')
def ve_adso(context):
	assert casilla_de(context, "Adso") != -1, "no se ve la de Adso"
	igual(casilla_de(context, "Guillermo"), -1)


@then('se ven casillas que antes no se veian')
def explora(context):
	nuevas = [v for v, antes in zip(casillas(context.r["Rejilla"]), casillas(context.antes["Rejilla"])) if v != -1 and antes == -1]
	assert len(nuevas) > 5, len(nuevas)


@then('la libreria sigue diciendo donde esta Adso')
def sigue(context):
	a = el(context.completo, "Adso")
	assert a and a["altura"] < 0x18, a


@then('ninguna descripcion nombra sueltas las teclas "{letras}"')
def sin_pistas(context, letras):
	textos = {t.name: t.description + json.dumps(t.inputSchema, ensure_ascii=False) for t in pregunta(context, "list_tools")}
	textos["instrucciones"] = context.mcp.instructions
	sueltas = re.compile(r"(?<![\w.])[%s](?![\w.])" % (letras + letras.lower()))
	igual({n: sueltas.findall(t) for n, t in textos.items() if sueltas.search(t)}, {})


def en_la_partida(context, quien):
	"""Lee de la partida lo que el servidor no cuenta, porque un jugador no siempre lo ve."""
	trozo = context.servidor.libAbadIA.save().decode("latin-1").split(f"// {quien}\n")[1].split("\n// ")[0]
	return {campo: int(valor) for valor, campo in re.findall(r"(?m)^(-?\d+)// (\w+)", trozo)}


@given('el Abad llega a su puerta y Guillermo esta al otro lado {llave} la llave')
def ante_la_puerta(context, llave):
	if llave == "con":
		ruta = os.path.join(context.partidas, "abad-tras-su-puerta.save")
		with open(ruta, encoding="latin-1") as f:
			antes, guillermo = f.read().split("// GUILLERMO\n")
		guillermo = guillermo.replace("8// permisosPuertas", "9// permisosPuertas", 1)
		with open(ruta, "w", encoding="latin-1") as f:
			f.write(antes + "// GUILLERMO\n" + guillermo)
	carga(context, "abad-tras-su-puerta")
	igual(context.r, {"cargada": "abad-tras-su-puerta"})
	igual(en_la_partida(context, "GUILLERMO")["permisosPuertas"], 9 if llave == "con" else 8)


@when('Guillermo se aparta de la puerta hasta que se abre')
def se_aparta(context):
	for _ in range(20):
		da_paso(context, "avanzar")
		if en_la_partida(context, "PUERTA 0")["estaAbierta"]:
			return
	raise AssertionError("no se ha abierto")


@then('la puerta del Abad esta {como}')
def puerta_del_abad(context, como):
	igual(en_la_partida(context, "PUERTA 0")["estaAbierta"], int(como == "abierta"))


@then('el Abad sigue dentro')
def dentro(context):
	igual(en_la_partida(context, "ABAD")["posX"], en_la_partida(context, "PUERTA 0")["posX"] - 1)


@then('Guillermo esta a mas de {casillas:d} casillas de la puerta')
def apartado(context, casillas):
	g, p = en_la_partida(context, "GUILLERMO"), en_la_partida(context, "PUERTA 0")
	igual(max(g["posX"] - p["posX"], g["posY"] - p["posY"]), casillas + 1)


@then('el Abad termina saliendo')
def sale(context):
	for _ in range(40):
		da_paso(context, "nada")
		if en_la_partida(context, "ABAD")["posX"] > en_la_partida(context, "PUERTA 0")["posX"] + 1:
			return
	raise AssertionError("no ha salido")


@given('Guillermo esta junto a las escaleras y amanece el dia 3')
def amanece(context):
	carga(context, "libro-en-las-escaleras")
	igual(context.r, {"cargada": "libro-en-las-escaleras"})
	da_paso(context, "nada")
	igual((context.r["dia"], context.r["momentoDia"]), (3, 1))
	assert context.r["numPantalla"] != 10, "ya esta en las escaleras"


@when('entra en la pantalla de las escaleras')
def entra(context):
	for _ in range(20):
		if da_paso(context, "avanzar")["numPantalla"] == 10:
			da_paso(context, "nada")
			return
	raise AssertionError("no ha entrado")


@then('el libro esta apartado en esas escaleras y lo lleva Jorge')
def libro_apartado(context):
	libro = en_la_partida(context, "OBJETO 0")
	igual((libro["posX"], libro["posY"], libro["altura"], libro["seHaCogido"]), (15, 46, 0, 1))


@then('no se ve ningun objeto')
def sin_objetos(context):
	igual(context.r["Objetos"], [])
