# DevOps

https://www.ibm.com/es-es/think/topics/devops

## Historia
- Antes de 2000: Desarrollo (Developers) y Sistemas (Operations) trabajaban de forma bastante independiente. Los desarrolladores creaban aplicaciones y los administradores se encargaban de instalarlas, mantenerlas y garantizar su disponibilidad.

- Problema: Los equipos tenían objetivos diferentes. Desarrollo quería publicar cambios rápidamente, mientras que Sistemas buscaba estabilidad y evitar errores. Esto generaba conflictos, retrasos y problemas en las implantaciones.

- 2001 – Agile: Se popularizan las metodologías ágiles, que promueven ciclos de desarrollo más cortos, colaboración y entregas frecuentes.

- 2008-2009 – Nacimiento de DevOps: Se empieza a impulsar una mayor colaboración entre Desarrollo y Operaciones. Patrick Debois y otros profesionales popularizan el movimiento DevOps.

- 2010-2015 – Automatización: Se extiende el uso de herramientas para automatizar pruebas, integración, despliegues y configuración de servidores. Aparecen prácticas como CI/CD e Infrastructure as Code.

- 2015 en adelante – Expansión: DevOps se consolida con tecnologías como Docker, Kubernetes, cloud computing y plataformas de automatización.

- Actualidad: DevOps es una cultura y conjunto de prácticas que buscan integrar desarrollo y administración de sistemas para entregar software de forma rápida, fiable y continua.

**Idea fundamental**: DevOps no consiste simplemente en utilizar nuevas herramientas, sino en cambiar la forma de trabajar: colaboración, automatización, comunicación y responsabilidad compartida.

![DevOps](images/devops.png)


## DevOps desde el punto de vista de Sistemas
Tradicionalmente, el administrador de sistemas se encargaba de instalar, configurar y mantener servidores y aplicaciones.

Con DevOps, muchas de estas tareas se automatizan y se integran en procesos repetibles.

Algunas responsabilidades del administrador de sistemas en un entorno DevOps son:
- Automatización: evitar tareas manuales repetitivas mediante scripts.
- Configuración de servidores: instalar paquetes, configurar servicios, usuarios, permisos y redes de forma automatizada.
- Despliegue de aplicaciones: actualizar aplicaciones y servicios sin tener que realizar todos los pasos manualmente.
- Infraestructura como código (IaC): definir servidores, redes y otros recursos mediante archivos de configuración.
- Monitorización: comprobar que las aplicaciones y los servidores funcionan correctamente.
- Seguridad: gestionar permisos, secretos, actualizaciones y vulnerabilidades.
- Recuperación: disponer de mecanismos para volver a una versión anterior cuando una actualización falla.

## Herramientas

| Herramienta | Para qué sirve | Ejemplo práctico |
|---|---|---|
| Docker | Contenedores | Empaquetar y ejecutar aplicaciones |
| Ansible | Automatización de configuración | Instalar y configurar Nginx en varios servidores |
| Terraform | Infraestructura como código | Crear máquinas virtuales, redes o contenedores |
| Jenkins | CI/CD | Automatizar pruebas y despliegues |
| Prometheus | Monitorización | Recoger métricas de servidores y aplicaciones |
| Grafana | Visualización | Consultar métricas en paneles |

## DevSecOps
DevSecOps integra la seguridad en las prácticas de DevOps.

Por ejemplo:
- Comprobar vulnerabilidades en las imágenes Docker.
- No guardar contraseñas ni tokens directamente en el código.
- Mantener actualizados los sistemas y las dependencias.
- Aplicar el principio de mínimo privilegio.
- Comprobar permisos y configuraciones antes de desplegar.

La idea fundamental es que la seguridad no debe ser una comprobación que se realiza únicamente al final del proyecto.


## CI/CD: Integración y entrega continua 
CI/CD son un conjunto de prácticas que permiten automatizar la integración, comprobación y despliegue de aplicaciones.

El objetivo es reducir el trabajo manual, evitar errores y conseguir que las actualizaciones lleguen a los servidores de forma rápida y controlada.

1. CI – Continuous Integration (Integración continua)

Consiste en integrar frecuentemente los cambios realizados por los desarrolladores en un repositorio compartido.

Cada vez que alguien sube cambios, se ejecutan automáticamente una serie de comprobaciones.

Por ejemplo:
- Comprobar que los archivos son correctos.
- Ejecutar pruebas automáticas.
- Comprobar que la aplicación se puede construir.
- Construir una nueva imagen Docker.

Ejemplo para un administrador de sistemas: cuando un desarrollador modifica una aplicación web, el sistema comprueba automáticamente que la nueva versión se puede construir y ejecutar.

2. CD – Continuous Delivery (Entrega continua)

Una vez que los cambios han superado las comprobaciones, se prepara automáticamente una versión lista para desplegar.

Por ejemplo:
- Construir la imagen Docker.
- Guardar la imagen en Docker Hub o un registro privado.
- Preparar la nueva versión para el servidor.
- Esperar la aprobación de un administrador antes de desplegarla en producción.
Ejemplo para un administrador de sistemas: Jenkins construye una nueva imagen Docker y la deja disponible para que el administrador autorice su instalación en producción.

3. CD – Continuous Deployment (Despliegue continuo)

Es el siguiente paso: los cambios que superan todas las comprobaciones se despliegan automáticamente en producción, sin necesidad de aprobación manual.

Por ejemplo:
- Se construye una nueva imagen Docker.
- Se publica en el registro.
- El servidor descarga la nueva imagen.
- Se sustituye el contenedor antiguo por el nuevo.

Ejemplo para un administrador de sistemas: cada actualización validada de la aplicación se instala automáticamente en el servidor.

Las aplicacion tipicas para CI / CD son **Github actions** y **Jenkins**

Sin embargo, vamos a hacerlo de forma manual, sin usar herramientas:

### Demo de CI/CD
En la carpeta de cicd-demo/

En Mac:
```
chmod +x deploy.sh
./.deploy.sh
```

En Windows:
```
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\deploy.ps1
```

y http://localhost:8080


Ahora, vamos a modifar el HTML y desplegar de nuevo.

```html
<html>
<body>
    <h1>My first CI/CD deployment</h1>
    <p>Version 2</p>
    <h2>Welcome to our new website!</h2>
    <p>This change was deployed automatically using Docker.</p>
</body>
</html>
```

Finalmente, 

vamos a cambiar el script para introducir unas pruebas:

```
# Test 1: Check required heading
grep -q "My first CI/CD deployment" index.html
echo "Test 1 passed: Heading found"

# Test 2: Check required keyword
grep -qi "Docker" index.html
echo "Test 2 passed: Keyword Docker found"

echo "All tests passed!"
```

Y Añadir una comprobación despues del despliegue:
```
echo "5. Checking application..."

sleep 2

curl -f http://localhost:8080

echo "Application is responding correctly!"
```