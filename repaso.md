# 🔁 Cola de repaso

Repetición espaciada con cajas (sistema Leitner). `/estudiar` toma las preguntas vencidas en el calentamiento y en el modo día malo.

- **Formato:** `- [cN · AAAA-MM-DD] pregunta — fuente`
  - `cN`: caja 1–5.
  - `AAAA-MM-DD`: próxima fecha de repaso.
  - `fuente`: enlace relativo al apunte o patrón de donde salió.
- **Acierto:** sube una caja; la fecha nueva es hoy + el intervalo de la caja nueva.
- **Fallo:** vuelve a `c1` con fecha de mañana.
- **Intervalos:** c1 = 1 día · c2 = 3 días · c3 = 7 días · c4 = 14 días · c5 = 30 días.
- **Acierto en c5:** la pregunta pasa a "Dominadas" con formato `- [dominada · AAAA-MM-DD] pregunta — fuente`.
- Se responde con tus palabras, sin mirar notas.

## Pendientes

- [c1 · 2026-12-30] ¿Cuál es la defensa principal contra un single point of failure y cómo se habría aplicado al MCAS? — 03-architecture/fundamentals/01-decisions-and-consequences.md
- [c1 · 2026-12-30] Además de qué se decidió, ¿qué debe quedar escrito para que una decisión de arquitectura se entienda dentro de un año? — 03-architecture/fundamentals/01-decisions-and-consequences.md
- [c1 · 2026-12-30] ¿Por qué el caso MCAS es también un problema de ética y de comunicación, no solo técnico? — 03-architecture/fundamentals/01-decisions-and-consequences.md
- [c1 · 2026-12-30] ¿Por qué se dice que la arquitectura de software es una meta-herramienta? — 03-architecture/fundamentals/02-ai-in-architecture.md
- [c1 · 2026-12-30] ¿Qué diferencia un problema esencial de uno incidental? Da un ejemplo de cada uno. — 03-architecture/fundamentals/03-architecture-limits.md
- [c1 · 2026-12-30] ¿Qué significa que el software tiene "conformidad" como propiedad esencial? — 03-architecture/fundamentals/03-architecture-limits.md
- [c1 · 2026-12-30] ¿Qué significa la "invisibilidad" del software y cuál es su remedio? — 03-architecture/fundamentals/03-architecture-limits.md
- [c1 · 2026-12-30] ¿En qué cuadrante de Eisenhower debe vivir el arquitecto, y qué se hace con los otros tres? — 03-architecture/fundamentals/03-architecture-limits.md
- [c1 · 2026-12-30] ¿Qué es el modelo C4 y cuáles son sus 4 niveles? — 03-architecture/fundamentals/04-what-an-architect-does.md
- [c1 · 2026-12-30] ¿Qué es un ADR y qué secciones tiene? — 03-architecture/fundamentals/04-what-an-architect-does.md
- [c1 · 2026-12-30] ¿Qué es una fitness function? Da un ejemplo concreto que podrías escribir. — 03-architecture/fundamentals/05-architecture-bad-practices.md
- [c1 · 2026-12-30] ¿Por qué correr reportes pesados sobre la base de datos operacional es una mala práctica, y cómo se evita? — 03-architecture/fundamentals/05-architecture-bad-practices.md
- [c1 · 2026-12-30] ¿Qué significa "el medio es el mensaje" al comunicar una arquitectura? — 03-architecture/fundamentals/06-problem-vs-solution-space.md
- [c1 · 2027-01-01] ¿Por qué `if edad >= 18 do true else false end` es redundante? — 05-projects/practice/diagnostico/01.exs
- [c1 · 2027-01-01] ¿Qué devuelve `"abc" <= 0` en Elixir y por qué no lanza error? — 05-projects/practice/diagnostico/01.exs
- [c1 · 2027-01-01] ¿Por qué en un guard conviene validar el tipo correcto (`is_number`) en lugar de excluir los incorrectos (`is_string`)? — 05-projects/practice/diagnostico/01.exs
- [c1 · 2027-01-01] En un guard que mezcla `and` y `or`, ¿por qué van paréntesis alrededor del `or`? — 05-projects/practice/diagnostico/01.exs

## Dominadas
