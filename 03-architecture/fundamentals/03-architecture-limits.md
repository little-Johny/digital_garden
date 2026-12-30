# 03 · Límites de la arquitectura de software

Curso de Fundamentos de Arquitectura de Software (Platzi), módulo 1 "Contexto", clase 3 ("Problemas esenciales vs incidentales").
Transcripción original: [`00-inbox/cuaderno/2026-12-28-PLZ-ARQ-03.md`](../../00-inbox/cuaderno/2026-12-28-PLZ-ARQ-03.md).

## Qué hace (y qué no hace) la arquitectura

- La arquitectura tiene que ver con **lo importante**: los aspectos que más pesan en un sistema.
- Soluciona los problemas **esenciales**.
- "La verdad yace en los detalles": la verdad es el código. Por eso el arquitecto debe saber programar, desplegar, testear y priorizar.

## Negociación continua

El arquitecto negocia enfoques o estrategias para resolver un problema, porque debe decidir con el equipo qué se prioriza y qué se sacrifica. Negocia porque casi nunca están todos los recursos: tiempo, voluntad, conocimiento, estabilidad.

**Costo de oportunidad:** lo que se pierde al elegir una opción. Ejemplo: un sistema muy seguro tiene como costo de oportunidad una menor usabilidad.

## Problemas esenciales vs. incidentales

La distinción viene de Fred Brooks ("No Silver Bullet", 1986).

- **Esencial:** viene del problema. Si el negocio tiene reglas complejas, esa complejidad existe con cualquier lenguaje o herramienta; no se elimina, solo se maneja. Suele estar en la lógica de negocio y en la toma de decisiones.
- **Incidental:** viene de cómo lo resolvemos. Son detalles de implementación y tareas técnicas; una herramienta mejor sí puede eliminarlos.

Propiedades de la complejidad esencial:
- **Complejidad:** el nivel de complejidad propio del sistema y de sus conceptos.
- **Conformidad:** el software se tiene que adaptar a cosas externas que no diseñamos y no podemos cambiar (la API de otro sistema, una regulación, un formato de un tercero), aunque sus reglas sean arbitrarias.
- **Tolerancia al cambio:** al software siempre le van a pedir cambios, porque es fácil de modificar. Hay que tener una estrategia para que el sistema cambie cuando se requiera.
- **Invisibilidad:** el software no tiene forma física; su estructura no se puede ver entera como un edificio, y por eso es difícil de comunicar. Los diagramas son el remedio.

## Matriz de Eisenhower

| | Urgente | No urgente |
|---|---|---|
| **Importante** | 1. Hacer ya (que pase pocas veces) | 2. Pensar y prevenir: aquí debe vivir el arquitecto |
| **No importante** | 3. Delegar | 4. Eliminar |

El arquitecto debe pasar su tiempo en lo importante y no urgente; si vive apagando incendios, nadie se ocupa de los problemas que todavía no explotan.

## Ejercicio

Lista de chequeo para clasificar problemas (esencial o incidental; cuadrante de Eisenhower).
