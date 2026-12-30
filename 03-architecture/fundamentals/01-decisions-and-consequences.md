# 01 · Decisiones de arquitectura y sus consecuencias reales

Curso de Fundamentos de Arquitectura de Software (Platzi), módulo 1 "Contexto", clase 1.
Transcripción original: [`00-inbox/cuaderno/2026-12-28-PLZ-ARQ-01.md`](../../00-inbox/cuaderno/2026-12-28-PLZ-ARQ-01.md).

## Idea central

Los sistemas se diseñan "no solo para que funcionen, sino para que no fallen cuando más importa". Además de escalabilidad, una decisión de arquitectura toca seguridad, privacidad, acceso y ética.

## Caso MCAS (Boeing 737 MAX)

El MCAS era un sistema de software del avión que bajaba la nariz de forma automática cuando detectaba un ángulo de ataque demasiado alto. Solo validaba un sensor, aunque el avión tenía dos. El sensor falló, el sistema empujó la nariz hacia abajo una y otra vez, y cayeron dos aviones (2018 y 2019).

Es un problema de arquitectura porque se debió evaluar qué otros sensores o factores debían estar relacionados con el MCAS. También es un problema de ética y comunicación: los pilotos no sabían que el sistema existía, porque la decisión no se comunicó a quienes cargaban con el riesgo.

### Single point of failure (SPOF)

Un componente que, si falla, tumba todo el sistema. Se evita con:
- **Redundancia:** más de una fuente o componente, comparándolas entre sí (si los dos sensores no coinciden, el sistema no actúa).
- **Guardrails y restricciones:** límites a lo que el componente puede hacer, para que su falla no arrastre al resto como daño colateral.

## Marco de decisiones

Una convención clara para tomar y comunicar decisiones. Debe ser explícito para no dejar cabos sueltos y que nadie pueda malinterpretar la decisión.

Para que alguien entienda una decisión dentro de un año, debe quedar escrito:
- el propósito o contexto,
- las restricciones y limitantes conocidas,
- las alternativas que se descartaron y por qué,
- las consecuencias o trade-offs que se aceptan.

Esto es la base de un ADR (Architectural Decision Record), que aparece en la clase 4.

## ARCHITECTURE.md

Describe la arquitectura y las decisiones importantes de un proyecto. Se lee para entender cómo funciona o cómo se diseñó, antes de extender o ajustar algo.

| Parte | Qué contiene |
|---|---|
| Propósito | Para qué se creó el proyecto y qué resuelve. |
| Mapa de módulos | Descripción o diagrama de cómo está organizado el proyecto, para que cuando algo falle se sepa dónde buscar. |
| Conceptos | Conceptos complejos, comúnmente propios de la lógica de negocio. Si se tienen claros, se entiende por qué se toman las decisiones. |
| Restricciones | Cosas conocidas que afectan el rendimiento o el resultado del proyecto y que no está en nuestro poder cambiar, o sería muy difícil resolver. |

## Preguntas de autorrevisión

- ¿Hay algún componente que, si falla, tumba todo el sistema? ¿Qué lo respalda?
- ¿La decisión quedó escrita con sus alternativas y sus consecuencias?
