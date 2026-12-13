# Optimización y rendimiento (Performance Tuning) en PySpark
En PySpark, **Performance Tuning** consiste en optimizar cómo Spark procesa, distribuye y almacena los datos para ejecutar las operaciones en el menor tiempo posible y utilizando eficientemente los recursos disponibles.

No se trata simplemente de escribir código Python más rápido. Se trata de conseguir que Spark trabaje mejor con sus recursos:

- CPU: aprovechar los núcleos de procesamiento.
- Memoria RAM: evitar consumos excesivos y errores de memoria.
- Disco: reducir lecturas y escrituras innecesarias.
- Red: minimizar el intercambio de datos entre nodos.
- Particiones: distribuir adecuadamente el trabajo entre los workers.

La documentación oficial de Apache Spark recoge varias técnicas para conseguirlo.

https://spark.apache.org/docs/latest/sql-performance-tuning.html

## RECORDAR
### Lazy Evaluation
Lazy evaluation (evaluación perezosa) en Apache Spark es una técnica por la que Spark no ejecuta las operaciones sobre los datos al momento de escribirlas, sino que registra los pasos en un plan y espera hasta que se llama a una acción para calcularlos.

https://answers.databricks.com/lazy-evaluation-spark

![lazy](images/pyspark.lazy.png)

### Hadoop 
Hadoop MapReduce sigue tradicionalmente una estructura Map → Shuffle → Reduce. Spark, en cambio, construye un plan de ejecución con todas las operaciones necesarias y busca la manera más eficiente de ejecutarlas. Ese plan es el DAG. (Directed Acyclic Graph)

Por ejemplo, para calcular las ventas por pais:

```python
resultado = (
    ventas
    .filter("importe > 100")
    .groupBy("pais_code")
    .sum("importe")
)
```
Spark construye un plan parecido a este:
1. Leer los datos de ventas.
2. Eliminar ventas inferiores o iguales a 100 €.
3. Reorganizar los datos por país (Shuffle)
4. Agrupar y sumar (Calcular el total de ventas de cada país)

Spark permite expresar las operaciones y construye y optimiza automáticamente el plan de ejecución (DAG). **declarative programming** - specificar lo que quieres, y Spark determina como lo hace. En cambio, en Hadoop hay que definir cada fase según MapReduce.

Hadoop requiere programar las fases Map y Reduce.

Hadoop MapReduce realizaría una operación equivalente utilizando dos fases principales: Map y Reduce, con una fase intermedia de Shuffle & Sort.

Hadoop MapReduce lo haría en 3 fases:
1. Map: Lee las ventas y filtra las que tienen importe > 100. Genera pares (pais_code, importe).
2. Shuffle & Sort: Reorganiza los datos para agrupar todas las ventas del mismo país.
3. Reduce: Suma los importes de cada país.

## Cache: reutilizar datos en memoria

Imagina que tenemos un DataFrame que utilizamos varias veces para realizar diferentes análisis.

Sin cache, Spark podría tener que volver a ejecutar las operaciones anteriores para obtener los datos.

Con cache(), podemos conservar el resultado para reutilizarlo.


![cache](images/pyspark.cache2.png)

(OJO: En la version nuestro, no he podido ver los datos en la GUI en cache)

![cache](images/pyspark.cache1.png)

¿Cuándo utilizarlo?
- Cuando reutilizamos un DataFrame varias veces.
- Cuando los cálculos anteriores son costosos.
- Cuando queremos evitar repetir lecturas y transformaciones.

Importante: `cache()` no ejecuta inmediatamente el procesamiento. Spark utiliza evaluación perezosa (Lazy Evaluation), por lo que necesitamos una acción como count() para materializar la caché.

**Deserialized (deserializado)**
Los datos se almacenan en memoria como objetos Java (JVM), es decir, Spark mantiene los objetos preparados para trabajar directamente con ellos como si fueran objetos.

**Serialized (serializado)**
Los datos se almacenan en memoria en un formato binario compacto.

![cache](images/pyspark.cache3.png)

## Optimizar los JOIN: Broadcast Join

![shuffle](images/pyspark.shuffle.png)

```python
resultado = ventas.groupBy("pais").sum("venta")
```

Un **Shuffle** es una operación en la que Spark necesita mover datos entre diferentes nodos del clúster para reorganizarlos.

La reorganización requiere mover información, y mover información entre máquinas cuesta tiempo y recursos.

```python
df.explain() 
```

En el `explain()` plan o GUI, deberias ver algo como "hashpartitioning" que seria el Shuffle o redistribucion de datos.

### Shuffle con JOIN

Un JOIN puede causar un Shuffle tambien.

Suponemos qe tenemos una tabla (ventas) con millones de filas. Y queremos juntar un dataframe para mostrar los paises de ventas (paises). 
La tabla paises es pequeño, con aproximadamente 195 paises. ¿es correcto? 

![join](images/pyspark.join1.png)

![join](images/pyspark.join2.png)


```py
resultado = ventas.join(
    paises,
    on="pais_code",
    how="inner"
)

resultado.explain() # ver la estrategia

resultado.show()
```

Podemos enviar una copia de la tabla pequeña a cada nodo mediante un Broadcast Join.

````python
from pyspark.sql.functions import broadcast

resultado = ventas.join(
    broadcast(paises),
    on="pais_code",
    how="inner"
)
```

