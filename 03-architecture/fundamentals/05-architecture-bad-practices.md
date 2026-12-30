# 05 · Malas prácticas de arquitectura y cómo evitarlas

Curso de Fundamentos de Arquitectura de Software (Platzi), módulo 1 "Contexto", clase 5.
Transcripción original: [`00-inbox/cuaderno/2026-12-28-PLZ-ARQ-05.md`](../../00-inbox/cuaderno/2026-12-28-PLZ-ARQ-05.md).

## Puntos clave

- **Metodología estándar, pero adaptada** al contexto del equipo.
- **Valor agregado:** cada entrega debe aportar valor.
- **Probar continuamente** que la arquitectura se ejecuta como se diseñó, con fitness functions.

Antes, las metodologías entregaban valor después de mucho tiempo. Las metodologías ágiles entregan valor en periodos más cortos. La entrega de valor es cíclica, y en cada ciclo se define:
- el criterio de aceptación,
- los subproductos generados,
- la forma de comunicación.

## Malas prácticas

| Mala práctica | Qué es |
|---|---|
| Ilusión de productividad | Hacer productos que no retornan el valor esperado para la compañía: se dedica mucho tiempo y pueden no cumplir todos los criterios de aceptación. Hay mucha actividad, pero poco valor entregado. |
| Dependencia de proveedores | Atarse a un proveedor (vendor lock-in) de forma que cambiarlo sea muy caro o imposible. |
| Carga analítica en sistemas operacionales | Delegar el análisis de información a una parte del sistema cuya responsabilidad es ejecutar operaciones. |
| Resume Driven Development | Desarrollar pensando en el impacto que cada proyecto tendrá en el currículum. Lleva a incluir complejidad innecesaria. |
| Parálisis por análisis | El equipo de arquitectura tarda más de lo normal analizando, y el equipo de desarrollo queda en pausa por falta de orientación. |
| Sistemas infinitamente personalizables | Agregar capas y capas de personalización para resolver problemas que aún no existen y que no se sabe si llegarán a existir. |

### Ilusión de productividad con IA

El riesgo es mayor al usar IA: la herramienta permite ejecutar más cosas, así que se siente que se hizo más, aunque la solución quizá no sea completamente funcional. Más código generado no es más valor entregado.

### Carga analítica en sistemas operacionales

Una base de datos operacional (OLTP) atiende las transacciones del día a día: pagos, registros, actualizaciones. Si sobre ella se corren reportes o consultas analíticas pesadas (OLAP), compiten por los mismos recursos: las operaciones se vuelven lentas o se bloquean. Lo habitual es separar: una réplica de lectura o un data warehouse para el análisis.

## Fitness functions

Son las pruebas unitarias de la arquitectura: chequeos automáticos que verifican que el sistema mantiene una característica de arquitectura que nos importa. El concepto viene del libro *Building Evolutionary Architectures*.

Tipos: métricas, pruebas, monitoreo, ingeniería del caos y escaneo de seguridad.

Ejemplos:
- Un test que falla si un módulo de una capa llama directamente a otra capa que no debería conocer.
- Un chequeo en CI que falla si el tiempo de respuesta (p95) de un endpoint supera 300 ms.
- Un escaneo que falla si una dependencia tiene una vulnerabilidad crítica.
