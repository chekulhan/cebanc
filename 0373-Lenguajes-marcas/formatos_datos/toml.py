import tomllib

# tomllib.load() → reads bytes from a file ("rb").
# tomllib.loads() → reads a string (str).

with open("config.toml", "rb") as file:
    config = tomllib.load(file)

print(config["web_server"]["host"])
print(config["database"]["tables"])

# Para escribir (write), hay que instalar tomli-w

# Un uso de toml es para UV, la competencia de pip.
!uv --version

!uv init my-project
%cd my-project
!pwd
!uv add pyyaml

# Crear un archico main.py y ejecutarlo con uv
!uv run main.py


"""
uv es una herramienta moderna de gestión de paquetes y entornos de Python que ofrece varias ventajas frente a pip:
Ventajas de uv frente a pip
- Mayor velocidad: instala paquetes mucho más rápido.
- Simplicidad: integra varias herramientas de Python en una sola.
- Entornos virtuales: crea y gestiona entornos virtuales automáticamente.
- Gestión de dependencias: permite añadir, actualizar y eliminar dependencias fácilmente.
- Reproducibilidad: utiliza uv.lock para garantizar las mismas versiones de paquetes en diferentes equipos.
- Configuración del proyecto: utiliza pyproject.toml para gestionar la configuración y las dependencias.
- Versiones de Python: permite instalar y gestionar diferentes versiones de Python.
- Menos herramientas: reduce la necesidad de utilizar herramientas independientes como venv, pip-tools y pyenv.

En resumen: pip instala paquetes; uv gestiona todo el proyecto Python.
"""