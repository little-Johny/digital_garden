# 02 · IA en la arquitectura: herramienta o amenaza

Curso de Fundamentos de Arquitectura de Software (Platzi), módulo 1 "Contexto", clase 2.
Transcripción original: [`00-inbox/cuaderno/2026-12-28-PLZ-ARQ-02.md`](../../00-inbox/cuaderno/2026-12-28-PLZ-ARQ-02.md).

## Idea central

La IA puede verse como herramienta, amenaza u oportunidad. La respuesta útil es adaptarse y fortalecer las habilidades que la IA no reemplaza.

**Arquitectura:** estudio de la estructura de un sistema, sus propiedades y sus relaciones.

**Arquitectura de software = meta-herramienta:** la arquitectura decide qué herramientas usar (lenguajes, frameworks, IA) y cómo combinarlas. Es una herramienta por encima de las demás.

## La IA es inevitable: modelo de adopción de Rogers

El modelo de difusión de innovaciones de Rogers divide a las personas en 5 grupos según cuándo adoptan una tecnología nueva:

| Grupo (curso) | Nombre original | Cómo adopta |
|---|---|---|
| 1. Innovadores | Innovators | Primeros en probar, aceptan el riesgo. |
| 2. Visionarios | Early adopters | Necesitan pocas pruebas para sumarse al cambio. |
| 3. Pragmáticos | Early majority | Se integran cuando la mayoría lo hace y ya está probado que funciona. |
| 4. Conservadores | Late majority | Requieren muchas más pruebas para adoptar cambios. |
| 5. Escépticos | Laggards | Adoptan al final, o nunca. |

Mi ubicación: pragmático.

## Desarrollo con IA

- **Ciclos más cortos:** se produce más rápido.
- **Más atención al detalle, por necesidad:** si la IA genera más código, la revisión se vuelve el cuello de botella.
- **Nuevo patrón de desarrollo.**
- **Centro de costos:** la tecnología casi nunca es gratuita en un contexto corporativo. Implementar IA agrega un costo nuevo, que se recupera con volumen productivo.
- **Nuevos estándares de calidad, ¿más bajos o más altos?** Pueden bajar por el volumen de código que se genera con IA, o subir porque las personas tienen más tiempo para revisar a fondo. Depende de cuánto se revise.

## IA vs. arquitecto

| IA | Arquitecto |
|---|---|
| Código | Estructura |
| Software | Propiedades |
| | Relaciones |
| | Comunicación |
| | Estrategia |
| | Código |

El código aparece en las dos columnas porque el arquitecto debe programar, o al menos saber de código, para tener criterio en las decisiones que lo requieren. El arquitecto da estructura a un proyecto o sistema (no necesariamente de software) y la entiende; le preocupan sus propiedades y relaciones, y también cómo comunicar y qué estrategias usar para resolver. La IA genera código rápido, pero no decide los trade-offs con el contexto de la organización: costo, equipo, estrategia.

## Ejercicio

Lista de tecnologías que vi emerger durante mi vida, y mi rol en el modelo de Rogers:
- IA
- Software no-code / low-code
