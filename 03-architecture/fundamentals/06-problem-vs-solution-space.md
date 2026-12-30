# 06 · Espacio de problema vs. espacio de solución

Curso de Fundamentos de Arquitectura de Software (Platzi), módulo 1 "Contexto", clase 6 (en mi cuaderno: "Expectativas y comunicación").
Transcripción original: [`00-inbox/cuaderno/2026-12-28-PLZ-ARQ-06.md`](../../00-inbox/cuaderno/2026-12-28-PLZ-ARQ-06.md).

## Puntos clave

- Diferenciar el espacio del problema del espacio de solución.
- No luchar contra la ley de Conway.
- Alivianar la carga cognitiva.

## Espacio del problema y espacio de solución

```
¿Por qué?  ↔  ¿Qué?  ↔  ¿Cómo?
Producto  ←———————————→  Ingeniería
```

- **Espacio del problema (el porqué):** cuál es el problema, por qué se presenta, cuándo pasa. Está más del lado de producto.
- **Espacio de solución (el cómo):** cómo se puede resolver, cómo implementar algo para resolverlo. Está más del lado de ingeniería.
- **El qué:** el entregable final; el punto donde producto e ingeniería se encuentran.

Preguntas para explorar el problema antes de saltar a la solución:
- ¿Qué problema queremos resolver?
- ¿Por qué se necesita una solución?
- ¿Por qué ocurre?
- ¿Qué alternativas hay?
- ¿Por qué queremos hacerlo, dado el nivel de restricción conocido?

## Ley de Conway

> "Organizations which design systems... are constrained to produce designs which are copies of the communication structures of these organizations." — Melvin Conway

Los sistemas que diseña una compañía reflejan su estructura de comunicación. No se puede luchar contra eso; lo que hay que hacer es estructurar bien la comunicación. Llevado al extremo, se usa al revés (la "maniobra inversa de Conway"): si se quiere una arquitectura de servicios independientes, se organizan equipos independientes.

## Carga cognitiva

La cantidad de cosas que una persona tiene que entender o tener en mente para hablar de un tema. El arquitecto la aliviana comunicando con claridad y separando contextos: hablar del problema y hablar de la solución son dos momentos diferentes.

## El medio es el mensaje

La frase es de Marshall McLuhan: el formato que se usa para comunicar cambia lo que se entiende. La misma arquitectura explicada en un bloque de texto, en documentos enlazados o en un diagrama se entiende distinto, así que hay que elegir el medio según quién lo va a leer.

- **Hipertexto:** textos enlazados con más recursos (como una wiki o un ARCHITECTURE.md con enlaces).
- **Hipermedia:** medios de comunicación extra, aparte del texto (imágenes, video).
- **Diagramas:** el remedio a la invisibilidad del software (clase 3) y la base de C4 (clase 4).

Una buena comunicación genera mejor cultura, y eso se refleja en los entregables.

## Ejercicio

Reescribir un problema diferenciando el espacio del problema del de solución, usando los 5 porqués (5 whys).
