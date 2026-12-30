# 🗺️ Roadmap de estudio

Plan acordado el 2026-11-30. Una fase a la vez, con **1 frente principal + 1 secundario**. El inglés y Claude Code avanzan por el trabajo y por el propio sistema, sin horario aparte.

- **Sesión diaria:** `/estudiar` (L–V 17:30–18:30, fin de semana 2 h).
- **Semana tipo:** L, M, X, V → Elixir · J → SQL · fin de semana → transferencia a sistema-vuelos + cierre semanal · último fin de semana del mes → laboratorio de Claude Code.
- **Archivos:** [`registro.md`](registro.md) · [`repaso.md`](repaso.md) · [formato del cuaderno](06-resources/formato-cuaderno.md) · [criterio](02-concepts/criterio/README.md)

> El tablero (hook al abrir Claude en el garden) muestra como "siguiente" el primer `- [ ]` de la fase en curso, según el día: los jueves la sección SQL, el fin de semana la de transferencia. Mantener los ítems en orden.

---

## Fase 1 — Base (en curso)

- **Principal:** Platzi "Curso de Elixir: Modularización, Testing y Estructuras de Datos" + Hangman propio desde cero en `05-projects/elixir/hangman/`.
- **Secundario (jueves):** Platzi "Curso de PostgreSQL" + consultas propias.
- **Regla de avance:** no pasar a la clase siguiente hasta que la pieza de la actual funcione en tu Hangman.

### Diagnóstico

- [ ] Diagnóstico 1 — pattern matching, maps y keyword lists, funciones anónimas
- [ ] Diagnóstico 2 — Enum y pipe, módulos, recursión

### Elixir + Hangman

- [ ] PLZ 01 — Llevando Elixir al siguiente nivel
- [ ] PLZ 02 — Creación del proyecto con Mix (tú corres `mix new`)
- [ ] PLZ 03 — Completando el proyecto con IEx y Mix
- [ ] PLZ 04 — Dividiendo responsabilidades
- [ ] PLZ 05 — MapSet
- [ ] PLZ 06 — Structs
- [ ] PLZ 07 — Pruebas unitarias
- [ ] PLZ 08 — Doctests
- [ ] PLZ 09 — Behaviour
- [ ] PLZ 10 — Agents
- [ ] PLZ 11 — Siguientes pasos

### SQL (jueves)

- [ ] SQL 01 — Curso de PostgreSQL, clases 1–6
- [ ] SQL 02 — Curso de PostgreSQL, clases 7–12
- [ ] SQL 03 — Curso de PostgreSQL, clases 13–18 (JOINs)
- [ ] SQL 04 — Curso de PostgreSQL, clases 19–24
- [ ] SQL 05 — Curso de PostgreSQL, clases 25–29
- [ ] SQL 06 — Práctica propia: índices (`EXPLAIN`, cuándo ayuda un índice)
- [ ] SQL 07 — Práctica propia: transacciones (`BEGIN` / `ROLLBACK`, atomicidad)

### Transferencia (fin de semana)

- [ ] T1 — sistema-vuelos: proyecto con Mix y estructura de módulos (tras PLZ 02–04)
- [ ] T2 — sistema-vuelos Hito 1: structs (tras PLZ 06)
- [ ] T3 — sistema-vuelos Hito 2: funciones puras + tests (tras PLZ 07–08)
- [ ] T4 — sistema-vuelos: contrato con Behaviour o estado con Agent (definir en el cierre semanal, tras PLZ 09–10)

### Criterio de salida de la Fase 1

- [ ] Explico sin notas: pattern matching, structs vs maps, MapSet, tests y doctests, Behaviour, Agent
- [ ] Mi Hangman funciona completo y con tests verdes
- [ ] Explico y pruebo con consultas propias: LEFT vs INNER JOIN, NULL, una transacción

---

## Fase 2 — Datos (pendiente)

- **Principal:** Ecto con la guía oficial (en inglés): schema, changeset, `Repo`, `Ecto.Multi`, transacciones. Errores como valores (`{:ok, _}` / `{:error, _}`, `with`, funciones `!`) y ExUnit.
- **Secundario:** Platzi "Curso de Docker".
- **Transferencia:** sistema-vuelos con persistencia (Ecto + Postgres en `docker compose`).
- **Salida:** explico línea por línea el `docker-compose.yml` y el `Dockerfile` del trabajo; un script de trabajo con primera versión escrita por mí.

## Fase 3 — OTP y diseño (pendiente)

- **Principal:** Pragmatic Studio Elixir/OTP, retomando desde Servy (`05-projects/elixir/servy/`): procesos, GenServer, Supervisor. Después Oban (jobs, unique, reintentos).
- **Diseño:** cohesión y acoplamiento, módulos profundos, máquinas de estado, idempotencia, outbox, ledger de doble partida. Patrones GoF solo los que aparezcan en código real (refactoring.guru/es).
- **Transferencia:** sistema-vuelos con OTP (un proceso por vuelo).
- **Salida:** en un PR de trabajo, mi autorrevisión encuentra al menos un problema antes que el reviewer.

## Fase 4 — Consolidación (pendiente)

- Interfaz de sistema-vuelos (Phoenix / LiveView).
- Fundamentos de IA: contexto, tokens, por qué alucina, evals.
- Volver a revisar mis PRs viejos con ojos nuevos.

---

## Transversal (todas las fases)

### Inglés (vía trabajo, sin tiempo extra)

1. Leo cada review en inglés primero sin traductor.
2. Escribo yo los commits y títulos de PR en inglés; Claude corrige y explica.
3. Palabras nuevas al cuaderno con `EN` → [glosario](06-resources/ingles/glosario.md).

Pragmatic vuelve en la Fase 3: para entonces ya conoceré los conceptos y el inglés costará menos.

### Claude Code

- Uso diario en el trabajo con la regla de autorrevisión antes de cada PR.
- Mi sistema de estudio como material: lo leo, lo entiendo y los cambios los escribo yo.
- Laboratorio el último fin de semana de cada mes. Temas:
  - [ ] Skills: anatomía de un SKILL.md y cómo se activa
  - [ ] Hooks: eventos, JSON de entrada y salida (leer `.claude/hooks/tablero.exs`)
  - [ ] CLAUDE.md y memoria
  - [ ] Subagentes
  - [ ] MCP
  - [ ] Plugins
  - [ ] Worktrees y sesiones en paralelo
  - [ ] Evals: cómo saber si un prompt o una skill funciona

### Arquitectura de software (curso en paralelo)

Platzi "Curso de Fundamentos de Arquitectura de Software" (24 clases). Se agregó el 2026-12-29. Apuntes en [`03-architecture/fundamentals/`](03-architecture/fundamentals/); se repasa con preguntas de memoria antes de pasar los apuntes al repo.

- [x] Módulo 1 — Contexto (clases 1–6)
- [ ] Módulo 2 — Frugalidad (clases 7–10)
- [ ] Módulo 3 — Estructura del software (clases 11–16)
- [ ] Módulo 4 — Diseño del software (clases 17–19)
- [ ] Módulo 5 — Proyecto (clases 20–22)
- [ ] Epílogo (clases 23–24)

### Criterio

- Cada review de trabajo pasa por `/autopsia-pr` → patrón en [`02-concepts/criterio/`](02-concepts/criterio/README.md).
- Métrica: hallazgos y rondas de review por PR (tabla privada en las notas del trabajo). Meta: que baje con el tiempo.
