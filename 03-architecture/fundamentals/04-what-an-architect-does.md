# 04 · ¿Qué hace un arquitecto de software?

Curso de Fundamentos de Arquitectura de Software (Platzi), módulo 1 "Contexto", clase 4.
Transcripción original: [`00-inbox/cuaderno/2026-12-28-PLZ-ARQ-04.md`](../../00-inbox/cuaderno/2026-12-28-PLZ-ARQ-04.md).

## Las 4 funciones

| Función | Qué hace |
|---|---|
| Entender | Entiende las reglas de negocio, el problema y las posibles soluciones. |
| Diseñar | Diseña la solución y el sistema: elige tecnologías, herramientas, métodos y estilo de arquitectura, para generar productos que den valor. |
| Convencer | Logra que el equipo y la organización adopten sus decisiones, sabiendo que no siempre están todos los recursos. |
| Intervenir | Se mete al código: programa, prueba y verifica que el diseño se ejecutó como se pensó, sobre todo cuando algo falla. |

## Entender

Entender el contexto, tanto organizacional como técnico:
- **Requerimientos:**
  - **Funcionales:** lo que el sistema hace; un feature tangible de la lógica de negocio. Ejemplo: en una wallet, poder crear bolsillos diferentes.
  - **No funcionales:** qué tan bien lo hace; atributos de calidad como concurrencia, rendimiento, disponibilidad o un estándar de seguridad. No son solo infraestructura: describen cómo se debe comportar el sistema.
- **Estrategia** de la organización.
- **Capacidad:** restricciones y equipo disponible.

## Diseñar

Del nivel más general al más concreto: estilo arquitectónico → abstracciones → contenedores → componentes. Cada componente se define por sus dependencias, fronteras, métricas, patrones y pruebas, y se documenta en docs, código y diagramas.

### Herramientas de diseño

- **C4 (Simon Brown):** diagramas en 4 niveles de zoom, como un mapa: **Contexto** (el sistema y quién lo usa), **Contenedores** (apps, bases de datos, servicios), **Componentes** (las piezas dentro de cada contenedor) y **Código**. Es la misma secuencia de "Diseñar".
- **ADR (Architectural Decision Record):** documento corto por decisión: contexto, decisión, alternativas descartadas y consecuencias aceptadas (ver la clase 1).
- **UML** (Unified Modeling Language): notación estándar de diagramas.
- **TOGAF:** marco de arquitectura empresarial.
- Patrones de software, arquitecturas de referencia, modelos de gestión de riesgo, well-architected frameworks e IA.

## Convencer

El arquitecto casi nunca tiene autoridad directa sobre todos, y no siempre están todos los recursos. Si impone sin convencer, la gente rodea la decisión. Si convence, todos empiezan a aplicar las mismas prácticas; eso genera la cultura que crea los estándares de la compañía.

## Intervenir

Codificar y conocer cómo se ejecutó su diseño. "La verdad yace en los detalles" (clase 3).

## Ejercicio

Encontrar un problema personal que sea importante pero no urgente, y dedicarle tiempo a pensarlo.
