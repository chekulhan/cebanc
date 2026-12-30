# Google Colab
En Google Colab y Jupyter Notebook podemos utilizar comandos especiales para trabajar con archivos, ejecutar comandos del sistema operativo, instalar paquetes y controlar el entorno de ejecución.

Hay 3 formas principales de hacerlo:
1. Magic commands (% y %%): funcionalidades especiales de IPython.
2. Comandos del sistema operativo (!): ejecutar comandos directamente en la terminal.
3. Código Python: utilizar bibliotecas como os, subprocess o pathlib. (no se muestra aqui en las instrucciones)


**IPython (Interactive Python)** es un entorno interactivo que amplía Python y facilita trabajar con código.

Añade funcionalidades como:
- Comandos mágicos: %time, %%writefile, %pwd, etc.
- Comandos del sistema: permite ejecutar comandos con !, como !ls.
- Autocompletado: sugiere nombres de variables y funciones.
- Historial: guarda los comandos ejecutados.

Se utiliza en entornos como Jupyter Notebook y Google Colab, donde permite trabajar con Python de forma interactiva.

---

## 1. Magic commands (% y %%)
Los Magic Commands son instrucciones especiales de IPython que amplían las funcionalidades de Python.

Hay dos tipos:
- %: comandos de línea (Line Magic).
- %%: comandos de celda (Cell Magic).

| Comando                 | Descripción                                                     |
| ----------------------- | --------------------------------------------------------------- |
| `%pwd`                  | Muestra el directorio de trabajo actual.                        |
| `%ls`                   | Lista los archivos y directorios.                               |
| `%cd ruta`              | Cambia el directorio de trabajo.                                |
| `%who`                  | Muestra las variables definidas.                                |
| `%whos`                 | Muestra las variables y sus tipos.                              |
| `%history`              | Muestra el historial de comandos.                               |
| `%time`                 | Mide el tiempo de ejecución de una instrucción.                 |
| `%timeit`               | Ejecuta varias veces una instrucción para medir su rendimiento. |
| `%run script.py`        | Ejecuta un archivo Python.                                      |
| `%pip install paquete`  | Instala un paquete Python.                                      |
| `%lsmagic`              | Muestra los comandos mágicos disponibles.                       |

## B. Cell Magic (%%)
Se escriben al principio de una celda y afectan a todo su contenido.

| Comando                   | Descripción                                                |
| ------------------------- | ---------------------------------------------------------- |
| `%%writefile archivo.txt` | Escribe el contenido de la celda en un archivo.            |
| `%%capture`               | Captura la salida de una celda.                            |
| `%%time`                  | Mide el tiempo de ejecución de toda la celda.              |
| `%%timeit`                | Mide el rendimiento del código de la celda.                |
| `%%bash`                  | Ejecuta comandos Bash.                                     |
| `%%html`                  | Renderiza contenido HTML.                                  |
| `%%markdown`              | Renderiza contenido Markdown.                              |
| `%%script python`         | Ejecuta la celda utilizando el intérprete Python indicado. |


```python
%%writefile hello.txt
Hola, ¿qué tal?
¿Cómo estás?
```

```python
%%bash
echo "Hola desde Bash"
pwd
ls -l
```

```python
%%capture output

print("Hello")
print("How are you?")
# y posteriormente
print(output.stdout)
```

```python
%%time

total = 0

for i in range(1000000):
    total += i
```

```python
%%html

<h1>Hello!</h1>
<p>This is HTML rendered inside Colab.</p>
```


## 2. Comandos del sistema operativo (!)
El símbolo ! permite ejecutar comandos del sistema operativo directamente desde una celda Python.

Es especialmente útil para trabajar con archivos, directorios, procesos e instalaciones.

| Comando   | Descripción                                               | Ejemplo                        |
| --------- | --------------------------------------------------------- | ------------------------------ |
| `!pwd`    | Muestra el directorio actual.                             | `!pwd`                         |
| `!ls`     | Lista archivos y directorios.                             | `!ls -l`                       |
| `!cd`     | Cambia de directorio (no persiste en la siguiente celda). | `!cd /content`                 |
| `!mkdir`  | Crea un directorio.                                       | `!mkdir datos`                 |
| `!rmdir`  | Elimina un directorio vacío.                              | `!rmdir datos`                 |
| `!touch`  | Crea un archivo vacío.                                    | `!touch archivo.txt`           |
| `!cat`    | Muestra el contenido de un archivo.                       | `!cat archivo.txt`             |
| `!cp`     | Copia archivos.                                           | `!cp a.txt b.txt`              |
| `!mv`     | Mueve o renombra archivos.                                | `!mv a.txt b.txt`              |
| `!rm`     | Elimina archivos.                                         | `!rm archivo.txt`              |
| `!find`   | Busca archivos y directorios.                             | `!find /content -name "*.txt"` |
| `!echo`   | Muestra texto.                                            | `!echo "Hola"`                 |
| `!python` | Ejecuta un script Python.                                 | `!python app.py`               |
| `!pip`    | Instala paquetes.                                         | `!pip install pyyaml`          |

