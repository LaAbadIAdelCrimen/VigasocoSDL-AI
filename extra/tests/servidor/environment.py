# Carga el servidor MCP en este mismo proceso. Cómo pasarlas: extra/Docker/mcp/README.md
import importlib.util
import os
import shutil
import sys
import tempfile

AQUI = os.path.dirname(os.path.abspath(__file__))


def before_all(context):
	context.partidas = tempfile.mkdtemp()
	os.environ.update(ABADIA_PARTIDAS=context.partidas, ABADIA_ORDENES="", ABADIA_VIVO="", ABADIA_REGISTRO="")
	servidor = os.environ.get("SERVIDOR", "/opt/abadia")
	os.chdir(servidor)  # el servidor busca la librería en la carpeta actual
	sys.path.insert(0, servidor)
	receta = importlib.util.spec_from_file_location("servidor", os.path.join(servidor, "abadIA-MCP.py"))
	modulo = importlib.util.module_from_spec(receta)
	receta.loader.exec_module(modulo)
	context.servidor = modulo
	context.mcp = modulo.mcp


def before_scenario(context, scenario):
	for f in os.listdir(context.partidas):
		os.remove(os.path.join(context.partidas, f))
	for nombre in ("antes-de-morir.save", "a-oscuras.save", "a-oscuras-pasillo.save", "a-oscuras-antes-de-misa.save",
	               "abad-tras-su-puerta.save", "libro-en-las-escaleras.save"):
		shutil.copy(os.path.join(AQUI, nombre), context.partidas)


def after_all(context):
	shutil.rmtree(context.partidas, ignore_errors=True)
