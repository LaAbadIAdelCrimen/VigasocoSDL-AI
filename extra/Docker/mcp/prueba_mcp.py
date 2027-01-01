#!/usr/bin/env python3
"""Comprueba un servidor MCP de La Abadía del Crimen con un cliente real por stdio.

Uso:  python prueba_mcp.py [--solo-cargar NOMBRE] -- <orden que lanza el servidor>
Ej.:  python prueba_mcp.py -- podman run -i --rm -v abadia-partidas:/partidas abadia-mcp
Necesita: pip install -r requirements.txt (los de esta carpeta). Deja las dos primeras pantallas
en inicio.png y pantalla22.png.
"""
import asyncio
import base64
import json
import os
import sys

# El cliente de fastmcp 2.5.1 abandona si el servidor tarda más de 1 segundo en
# arrancar, y un contenedor suele tardar más. El de mcp no tiene ese límite.
from mcp import ClientSession, StdioServerParameters
from mcp.client.stdio import stdio_client

HERRAMIENTAS = {"step",
                "ver_pantalla", "pulsar", "guardar_partida", "cargar_partida"}


class Fallo(Exception):
    pass


async def main(orden, solo_cargar):
    servidor = StdioServerParameters(command=orden[0], args=orden[1:], env=dict(os.environ))
    async with stdio_client(servidor) as (lee, escribe), ClientSession(lee, escribe) as c:
        try:
            await asyncio.wait_for(c.initialize(), 60)
            await pruebas(c, solo_cargar)
            return 0
        except (Fallo, asyncio.TimeoutError) as e:
            print("PRUEBA FALLIDA:", str(e) or "el servidor no responde", flush=True)
            return 1


async def pruebas(c, solo_cargar):
    async def contenido(nombre, args):
        r = await c.call_tool(nombre, args)
        if r.isError:
            raise Fallo(f"{nombre}: {r.content[0].text}")
        return r.content[0]

    async def llama(nombre, /, **args):
        return json.loads((await contenido(nombre, args)).text)

    def comprueba(que, bien, detalle=""):
        print("OK   " if bien else "FALLO", que, detalle, flush=True)
        if not bien:
            raise Fallo(que)

    async def imagen():
        return base64.b64decode((await contenido("ver_pantalla", {})).data)

    if solo_cargar:
        r = await llama("cargar_partida", nombre=solo_cargar)
        comprueba("la partida guardada sigue disponible", r == {"cargada": solo_cargar}, r)
        estado = await llama("step", controles=[0] * 70)
        comprueba("y está en la pantalla 22", estado["numPantalla"] == 22)
        return

    nombres = {t.name for t in (await c.list_tools()).tools}
    comprueba("lista de herramientas", nombres == HERRAMIENTAS, sorted(nombres))
    estado = await llama("step", controles=[0] * 70)
    comprueba("step", estado["numPantalla"] == 23, f"pantalla {estado['numPantalla']}")
    comprueba("step no da lo que un jugador no ve",
              "bonus" not in estado and "numeroRomano" not in estado and estado["porcentaje"] == 0)
    png = await imagen()
    with open("inicio.png", "wb") as f:
        f.write(png)
    comprueba("ver_pantalla", png.startswith(b"\x89PNG"), f"{len(png)} bytes")
    comprueba("ver_pantalla no avanza el juego", png == await imagen())

    r = await llama("pulsar", tecla="izquierda", veces=1)
    comprueba("pulsar izquierda", r["pasos"] == 1, r)
    r = await llama("pulsar", tecla="arriba", veces=40)
    comprueba("pulsar arriba sale de la primera pantalla",
              r["pasos"] == 18 and r["motivo"] == "cambio_pantalla", r)
    with open("pantalla22.png", "wb") as f:
        f.write(await imagen())
    guardado = await llama("step", controles=[0] * 70)
    comprueba("ahora es la pantalla 22", guardado["numPantalla"] == 22)
    print("Lo básico funciona", flush=True)

    sitio = lambda e: [(p["nombre"], p["posX"], p["posY"]) for p in e["Personajes"] if p["id"] == 0]
    await llama("guardar_partida", nombre="prueba-mcp")
    referencia = await llama("step", controles=[0] * 70)
    for _ in range(3):
        r = await llama("pulsar", tecla="arriba", veces=10)
    lejos = await llama("step", controles=[0] * 70)
    comprueba("Guillermo se ha movido", sitio(lejos) != sitio(referencia), f"{sitio(referencia)} -> {sitio(lejos)}")
    await llama("cargar_partida", nombre="prueba-mcp")
    vuelta = await llama("step", controles=[0] * 70)
    comprueba("cargar devuelve al punto guardado",
              sitio(vuelta) == sitio(referencia) and vuelta["numPantalla"] == referencia["numPantalla"], sitio(vuelta))
    ruta = os.path.join(os.environ.get("ABADIA_PARTIDAS", ""), "prueba-mcp.save")
    if os.path.exists(ruta):  # solo si el servidor corre en esta misma máquina
        with open(ruta, encoding="latin-1") as f:
            datos = f.read()
        with open(ruta.replace("prueba-mcp", "prueba-fin"), "w", encoding="latin-1") as f:
            f.write(datos.replace("0// haFracasado", "1// haFracasado"))
        r = await llama("cargar_partida", nombre="prueba-fin")
        comprueba("no carga una partida ya terminada", "terminada" in r.get("error", ""), r)
    print("Todo correcto")


if __name__ == "__main__":
    if "--" not in sys.argv:
        sys.exit(__doc__)
    corte = sys.argv.index("--")
    previos = sys.argv[1:corte]
    sys.exit(asyncio.run(main(sys.argv[corte + 1:], previos[1] if previos[:1] == ["--solo-cargar"] else None)))
