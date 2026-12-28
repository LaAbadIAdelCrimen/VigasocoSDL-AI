#!/usr/bin/env python3
"""Comprueba un servidor MCP de La Abadía del Crimen con un cliente real por stdio.

Uso:  python prueba_mcp.py [--solo-cargar NOMBRE] -- <orden que lanza el servidor>
Ej.:  python prueba_mcp.py -- podman run -i --rm -v abadia-partidas:/partidas abadia-mcp
Necesita: pip install -r requirements.txt (los de esta carpeta). Deja la primera pantalla en pantalla.png.
"""
import asyncio
import base64
import json
import os
import sys

from fastmcp import Client
from fastmcp.client.transports import StdioTransport

HERRAMIENTAS = {"seguir_npc_completo", "ejecutar_comando_alto_nivel", "step",
                "ver_pantalla", "pulsar", "guardar_partida", "cargar_partida"}


async def main(orden, solo_cargar):
    transporte = StdioTransport(orden[0], orden[1:], env=dict(os.environ))
    async with Client(transporte) as c:
        async def llama(nombre, **args):
            return json.loads((await c.call_tool(nombre, args))[0].text)

        def comprueba(que, bien, detalle=""):
            print("OK   " if bien else "FALLO", que, detalle, flush=True)
            if not bien:
                sys.exit(1)

        async def imagen():
            r = (await c.call_tool("ver_pantalla", {}))[0]
            return base64.b64decode(r.data)

        if solo_cargar:
            r = await llama("cargar_partida", nombre=solo_cargar)
            comprueba("la partida guardada sigue disponible", r == {"cargada": solo_cargar}, r)
            estado = await llama("step", controles=[0] * 70)
            comprueba("y está en la pantalla 22", estado["numPantalla"] == 22)
            return

        nombres = {t.name for t in await c.list_tools()}
        comprueba("lista de herramientas", nombres == HERRAMIENTAS, sorted(nombres))
        estado = await llama("step", controles=[0] * 70)
        comprueba("step", estado["numPantalla"] == 23, f"pantalla {estado['numPantalla']}")
        png = await imagen()
        with open("pantalla.png", "wb") as f:
            f.write(png)
        comprueba("ver_pantalla", png.startswith(b"\x89PNG"), f"{len(png)} bytes")
        comprueba("ver_pantalla no avanza el juego", png == await imagen())

        r = await llama("pulsar", tecla="izquierda", veces=1)
        comprueba("pulsar izquierda", r["pasos"] == 1, r)
        r = await llama("pulsar", tecla="arriba", veces=40)
        comprueba("pulsar arriba sale de la primera pantalla",
                  r["pasos"] == 18 and r["motivo"] == "cambio_pantalla", r)
        guardado = await llama("step", controles=[0] * 70)
        comprueba("ahora es la pantalla 22", guardado["numPantalla"] == 22)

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
        print("Todo correcto")


if __name__ == "__main__":
    if "--" not in sys.argv:
        sys.exit(__doc__)
    corte = sys.argv.index("--")
    previos = sys.argv[1:corte]
    asyncio.run(main(sys.argv[corte + 1:], previos[1] if previos[:1] == ["--solo-cargar"] else None))
