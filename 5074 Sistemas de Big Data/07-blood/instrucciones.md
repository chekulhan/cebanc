https://blood-lang.org/

```
docker compose up -d --build

podman compose up -d --build
```

No hace falta copiar la carpeta hello. Se hace al conectar con el contenedor y ejecutar el comando de blood para iniciar un proyecto.

La carpeta .devcontainer es para crear un entorno más integrado con VSCode y el contenedor. Es opcional.
Al abrir carpeta: Command Palette: Dev Containers: Reopen in Container

```
docker exec -it blood-dev bash

podman exec -it blood-dev bash
```


```
blood new hello
```

Se crea una carpeta con los archivos necesarios

```
cd hello
blood check
blood test
blood run
```



```
docker compose down

podman compose down
```