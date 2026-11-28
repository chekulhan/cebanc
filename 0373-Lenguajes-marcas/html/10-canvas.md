# HTML5 Canvas: historia, características y aplicaciones
## 1. ¿Qué es HTML Canvas?
Canvas es un elemento de HTML5 que permite dibujar gráficos y crear contenido visual directamente en una página web mediante JavaScript.

Su nombre, canvas, significa «lienzo» en inglés. Es una buena comparación porque funciona como un lienzo en blanco sobre el que podemos dibujar diferentes elementos: líneas, círculos, rectángulos, polígonos, imágenes, textos y animaciones.

A diferencia de los elementos HTML tradicionales, los dibujos de Canvas no son elementos independientes del DOM. Una vez dibujados, forman parte de una superficie gráfica (un conjunto de píxeles).

Por ejemplo, podemos utilizar Canvas para:
- Dibujar figuras geométricas.
- Crear animaciones.
- Desarrollar videojuegos.
- Crear gráficos y visualizaciones de datos.
- Manipular y procesar imágenes.
- Crear aplicaciones interactivas.

## 2. Historia de Canvas
Antes de la aparición de Canvas, crear gráficos y animaciones complejas en páginas web era bastante más complicado.

Durante los primeros años de Internet, las páginas web estaban principalmente formadas por texto, imágenes y elementos HTML básicos.

Para conseguir animaciones, gráficos interactivos y contenido multimedia se utilizaban tecnologías externas, como:
- Adobe Flash: permitía crear animaciones, videojuegos y aplicaciones interactivas. Necesitaba un complemento (plugin) instalado en el navegador.
- Java Applets: permitían ejecutar aplicaciones Java dentro del navegador, pero también necesitaban tecnología adicional.
- GIF animados: permitían mostrar pequeñas animaciones, pero no ofrecían interactividad real.

![Applets](../images/applets.png)


El problema de estas tecnologías era que dependían de complementos externos, tenían problemas de compatibilidad y, en algunos casos, presentaban riesgos de seguridad.

Con la evolución de HTML5 surgió **Canvas** como una alternativa nativa del navegador.
- 2004: Apple introdujo Canvas en su navegador Safari como parte de una propuesta para crear gráficos interactivos.
- 2005-2006: otros navegadores comenzaron a incorporar soporte para Canvas.
- 2014: HTML5 se convirtió en una recomendación oficial del W3C, incluyendo el elemento Canvas.

Esto permitió crear gráficos y animaciones directamente con HTML y JavaScript, sin necesitar plugins externos.


![Overview](../images/canvas.overview.png)

## 3. ¿Cómo funciona Canvas?

Para utilizar Canvas necesitamos dos elementos principales:

1. Un elemento HTML <canvas> que define el espacio donde dibujaremos.
2. JavaScript, que contiene las instrucciones para realizar los dibujos.

```html
<canvas id="myCanvas" width="500" height="300"></canvas>
```

Después, desde JavaScript obtenemos el contexto de dibujo:

```javascript
const canvas = document.getElementById("myCanvas");
const ctx = canvas.getContext("2d");
```

El contexto (ctx) proporciona los métodos y propiedades que permiten dibujar.

![Funciones](../images/canvas.functions.png)

**Dibujar figuras geométricas: fill(), stroke() y arc()**

Canvas permite dibujar diferentes figuras geométricas utilizando JavaScript. Para ello, dispone de métodos que permiten crear rectángulos, círculos, líneas y formas personalizadas.

Es importante distinguir entre dos conceptos: rellenar una figura (fill) y dibujar su contorno (stroke).

#### Rellenar figuras: fill()
El método fill() permite rellenar una figura con un color.

Por ejemplo, para dibujar un rectángulo rojo:

```javascript
ctx.fillStyle = "red";
ctx.fillRect(50, 50, 100, 100);
```
El método fillRect() dibuja directamente el rectángulo, sin necesidad de utilizar beginPath().

**Dibujar el contorno: stroke()**

```javscript
ctx.strokeStyle = "blue";
ctx.lineWidth = 5;

ctx.strokeRect(50, 50, 100, 100);
```

Podemos utilizar fill() y stroke() juntos para crear una figura con relleno y contorno de diferentes colores.

**Crear figuras mediante paths: beginPath()**
No todas las figuras tienen un método específico como fillRect() o strokeRect().

Para crear figuras personalizadas, utilizamos los denominados paths (trazados).

Un path es un recorrido formado por puntos y líneas que permite definir una figura.

```javascript
ctx.beginPath();

ctx.moveTo(250, 50);
ctx.lineTo(350, 200);
ctx.lineTo(150, 200);

ctx.closePath();

ctx.fillStyle = "green";
ctx.fill();

ctx.strokeStyle = "black";
ctx.lineWidth = 3;
ctx.stroke();
```

**Dibujar círculos y arcos: arc()**

![Circulos](../images/canvas.circulos.png)

## 4. Canvas y los sistemas de coordenadas
Canvas utiliza un sistema de coordenadas para determinar dónde se dibuja cada elemento.

El punto de origen (0, 0) está situado en la esquina superior izquierda.
- El eje X aumenta hacia la derecha.
- El eje Y aumenta hacia abajo.

![Funciones](../images/canvas.coordinadas.png)

## 5. Canvas y la interactividad
Canvas también permite crear aplicaciones interactivas utilizando los eventos de JavaScript.

Podemos detectar cuándo el usuario hace clic, mueve el ratón o mantiene pulsado un botón.

Algunos eventos habituales son:

![Eventos](../images/canvas.eventos.png)

```javascript
canvas.addEventListener("click", function(event) {

    const x = event.offsetX;
    const y = event.offsetY;

    ctx.beginPath();
    ctx.arc(x, y, 20, 0, Math.PI * 2);

    ctx.fillStyle = "blue";
    ctx.fill();

});
```


## 6. ¿Para qué se utiliza Canvas actualmente?

![Usos](../images/canvas.usos.png)

https://phaser.io/

https://phaser.io/oss/examples


![Phaser](../images/phaser.png)

## 7. Canvas y WebGL

Canvas puede utilizar diferentes contextos de dibujo:

![WebGL](../images/canvas.webgl.png)

```javascript
// Contexto 2D
const ctx = canvas.getContext("2d");

// Contexto WebGL
const gl = canvas.getContext("webgl");
```

Es importante entender que WebGL no es una biblioteca de JavaScript, sino una API gráfica que permite comunicarse con la GPU desde el navegador.




# WebGL
WebGL (Web Graphics Library) es una tecnología que permite representar gráficos 2D y 3D directamente en el navegador web, utilizando la GPU (tarjeta gráfica) del dispositivo, sin necesidad de instalar plugins adicionales.

Antes de que los navegadores incorporasen tecnologías gráficas como WebGL, las animaciones y experiencias interactivas avanzadas se desarrollaban principalmente mediante plugins externos que había que instalar en el navegador.

Los más conocidos fueron:
- Adobe Flash (1996): Permitía crear animaciones, juegos, botones interactivos y contenido multimedia. Se utilizaba muchísimo en páginas web.
- Java Applets (1995): Permitían ejecutar pequeños programas Java dentro del navegador, incluyendo animaciones y aplicaciones interactivas.
- Microsoft Silverlight (2007): Alternativa a Flash para reproducir contenido multimedia y desarrollar aplicaciones web interactivas.

Principalmente por problemas de seguridad, consumo de recursos, incompatibilidad con dispositivos móviles y la evolución de los estándares web (HTML5, CSS3 y JavaScript).


Breve historia
- 2006-2009: Se desarrolla a partir de OpenGL ES 2.0, una tecnología gráfica pensada inicialmente para dispositivos móviles y sistemas integrados.

- 2011: Se publica oficialmente WebGL 1.0, impulsado por Khronos Group. Los principales navegadores comienzan a incorporarlo.

- 2017: Aparece WebGL 2.0, basado en OpenGL ES 3.0, que incorpora mejoras gráficas, más funcionalidades y mayor rendimiento.

- Actualidad: WebGL sigue siendo una tecnología importante para representar gráficos 3D en navegadores, aunque empieza a convivir con tecnologías más modernas como WebGPU.

## Usos de WebGL

Algunos de sus usos más habituales son:
1. Videojuegos 3D: Juegos que funcionan directamente en el navegador.
2. Visualizaciones interactivas: Representación de grandes cantidades de datos mediante gráficos 2D y 3D.
3. Diseño y arquitectura: Visualización de edificios, productos y modelos tridimensionales.
4. Simulaciones: Entornos virtuales, simuladores y experiencias interactivas.
5. Aplicaciones web: Mapas, modelos 3D y experiencias visuales avanzadas.

| Tecnología | Función |
|---|---|
| WebGL | API que permite comunicarse con la GPU para dibujar gráficos. |
| Three.js | Biblioteca JavaScript que simplifica el desarrollo de gráficos 3D utilizando WebGL. |
| Babylon.js | Motor 3D para crear videojuegos y experiencias interactivas. |
| PlayCanvas | Motor y entorno de desarrollo para experiencias 3D web. |
| WebGPU | API gráfica más moderna que permite aprovechar mejor las capacidades de las GPU. |

**Idea importante**: WebGL no es un plugin que se instala en el navegador. Es una funcionalidad integrada en los navegadores modernos. Bibliotecas como Three.js permiten trabajar con gráficos 3D sin tener que programar directamente toda la complejidad de WebGL.

En definitiva, WebGL ha permitido llevar los gráficos 3D al navegador sin depender de plugins externos como Flash o Java Applets, que fueron habituales en la web de hace años.

WebGL es bastante complicado, ya que es un API de Javascript que interactua directamente con el GPU. Asi, puede ser más facil aprender y usar un framework como ThreeJS.

```html
    <canvas></canvas>

    <script>
    const canvas = document.querySelector("canvas");

    // Request access to WebGL
    const gl = canvas.getContext("webgl");

    // Set background colour
    gl.clearColor(1, 0, 0, 1);

    // Clear the canvas
    gl.clear(gl.COLOR_BUFFER_BIT);

    </script>
```

![threejs](../images/threejs.png)


**¿Te gusta este mundo de animaciones e iteractividad?** Echar un vistazo a https://threejs.org/ y aprender como se usa: https://threejs.org/manual/

OJO: Realmente se montan un servidor web con Node para ejecutar threejs. Pero se puede también usar un CDN como lo he hecho en este ejemplo. Fijate en el import.

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Three.js - Simple Box</title>

    <style>
        body {
            margin: 0;
            overflow: hidden;
        }
    </style>
</head>
<body>

<script type="module">

    // Import Three.js
    import * as THREE from
    'https://cdn.jsdelivr.net/npm/three@0.180.0/build/three.module.js';

    // Create scene
    const scene = new THREE.Scene();
    scene.background = new THREE.Color(0xeeeeee);

    // Create camera
    const camera = new THREE.PerspectiveCamera(
        75,
        window.innerWidth / window.innerHeight,
        0.1,
        1000
    );

    camera.position.z = 5;

    // Create renderer
    const renderer = new THREE.WebGLRenderer({ antialias: true });
    renderer.setSize(window.innerWidth, window.innerHeight);
    document.body.appendChild(renderer.domElement);

    // Create a box
    const geometry = new THREE.BoxGeometry(2, 2, 2);

    const material = new THREE.MeshBasicMaterial({
        color: 0x0099ff
    });

    const box = new THREE.Mesh(geometry, material);

    scene.add(box);

    // Animation
    function animate() {

        requestAnimationFrame(animate);

        box.rotation.x += 0.01;
        box.rotation.y += 0.01;

        renderer.render(scene, camera);
    }

    animate();

    // Adjust to window size
    window.addEventListener('resize', () => {
        camera.aspect = window.innerWidth / window.innerHeight;
        camera.updateProjectionMatrix();
        renderer.setSize(window.innerWidth, window.innerHeight);
    });

</script>

</body>
</html>


```