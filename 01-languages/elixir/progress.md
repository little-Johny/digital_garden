# Progreso de Aprendizaje: Elixir

Seguimiento del progreso basado en la [guía de evaluación](../../06-resources/learning-evaluation-guide.md).

**Última actualización:** 2026-07-13

---

## Estado por Checkpoint

### Checkpoint 1: Fundamentos ✅ Completo

| Tema               | Estado | Archivo                                   |
| ------------------ | ------ | ----------------------------------------- |
| Modos de ejecución | ✅     | `core/fundamentals/execution-modes.md`    |
| Tipos de datos     | ✅     | `core/fundamentals/data-types.md`         |
| Operadores         | ✅     | `core/fundamentals/operators.md`          |
| Pattern matching   | ✅     | `core/fundamentals/pattern-matching.md`   |
| Control de flujo   | ✅     | `core/fundamentals/control-structures.md` |

**Evaluación:** Resolver ejercicios de Exercism que validen estos conceptos.

---

### Checkpoint 2: Composición ✅ Completo

| Tema               | Estado | Archivo                                            |
| ------------------ | ------ | -------------------------------------------------- |
| Funciones          | ✅     | `core/fundamentals/functions.md`                   |
| Módulos            | ✅     | `core/fundamentals/modules.md`                     |
| Recursión          | ✅     | `core/fundamentals/recursion.md`                   |
| Estructuras        | ✅     | `core/fundamentals/associative-data-structures.md` |
| Enums/Streams/Pipe | ✅     | `core/fundamentals/enums.md`                       |

**Evaluación:** Implementar algoritmos con recursión pura (sin Enum).

---

### Checkpoint 3: Aplicación 🔄 En progreso

| Tema              | Estado | Archivo                             |
| ----------------- | ------ | ----------------------------------- |
| Procesos (básico) | ✅     | `core/fundamentals/processes.md`    |
| I/O y archivos    | ✅     | `core/fundamentals/io-file-path.md` |
| Fechas y tiempo   | ✅     | `core/fundamentals/dates-time.md`   |
| Manejo de errores | ⬜     | -                                   |
| Mix (proyectos)   | ⬜     | -                                   |
| Structs           | ⬜     | -                                   |
| Protocolos        | ⬜     | -                                   |

**Evaluación:** Crear proyecto con Mix que procese archivos reales.

> ⚠️ Nota: el proyecto `core/projects/hangman-clonado/` fue clonado como referencia, no resuelto.
> Sus conceptos (structs, tests, GenServer, protocols) NO cuentan como practicados.
> El Hangman propio se construye desde cero en `05-projects/elixir/hangman/` siguiendo el curso intermedio de Platzi (Fase 1 del [ROADMAP](../../ROADMAP.md)).

---

### Checkpoint 4: Dominio ⬜ Pendiente

| Tema             | Estado | Archivo |
| ---------------- | ------ | ------- |
| GenServer        | ⬜     | -       |
| Supervisores     | ⬜     | -       |
| OTP              | ⬜     | -       |
| Metaprogramación | ⬜     | -       |
| Releases         | ⬜     | -       |

**Evaluación:** Construir aplicación con supervisión y tolerancia a fallos.

---

## Ejercicios Completados

### Exercism (en `exercism/`)

| #   | Ejercicio               | Conceptos                                |
| --- | ----------------------- | ---------------------------------------- |
| 1   | hello-world             | Módulos, funciones                       |
| 2   | lasagna                 | Funciones, aridad                        |
| 3   | pacman-rules            | Booleanos, condicionales                 |
| 4   | secrets                 | Funciones anónimas, Bitwise              |
| 5   | log-level               | Atoms, cond, argumentos por defecto      |
| 6   | language-list           | Listas                                   |
| 7   | guessing-game           | Pattern matching, guards                 |
| 9   | kitchen-calculator      | Tuplas, pattern matching                 |
| 11  | bird-count              | Recursión, listas                        |
| 12  | high-score              | Maps, atributos de módulo                |
| 13  | city-office             | Documentación, typespecs                 |
| 14  | german-sysadmin         | Charlists, case                          |
| 15  | rpg-character-sheet     | IO (puts/gets/inspect)                   |
| 16  | name-badge              | nil, if                                  |
| 17  | take-a-number           | Procesos, send/receive                   |
| 18  | wine-cellar             | Keyword lists                            |
| 19  | paint-by-number         | Bitstrings                               |
| 20  | dna-encoding            | Recursión de cola, bitstrings            |
| 21  | library-fees            | NaiveDateTime, fechas                    |
| 22  | basketball-website      | Access Behaviour, get_in, recursión      |

### Incompletos

| #   | Ejercicio               | Estado                                          |
| --- | ----------------------- | ----------------------------------------------- |
| 10  | high-school-sweetheart  | ⚠️ Parcial: falta implementar `pair/2`          |

### Pendientes Recomendados

| Ejercicio        | Evalúa                                    | Prioridad |
| ---------------- | ----------------------------------------- | --------- |
| `bob`            | Pattern matching, condicionales           | Alta      |
| `roman-numerals` | Recursión, pattern matching               | Alta      |
| `list-ops`       | Implementar map/filter/reduce manualmente | Alta      |
| `accumulate`     | Funciones anónimas, Enum                  | Media     |
| `strain`         | Filter sin usar Enum.filter               | Media     |

---

## Retos de Auto-evaluación

### Checkpoint 1-2: Recursión Pura ✅ Completo (2026-07-13)

Implementados sin usar Enum en el proyecto [manifiesto-kepler](core/projects/manifiesto-kepler/README.md):

- [x] `sum/1` - Sumar elementos de una lista (`Manifiesto.total/1`)
- [x] `reverse/1` - Invertir una lista (`Manifiesto.invertir/1`)
- [x] `my_map/2` - Implementar map (`Manifiesto.mapear/2`)
- [x] `my_filter/2` - Implementar filter (`Manifiesto.filtrar/2`)
- [x] `my_reduce/3` - Implementar reduce (`Manifiesto.reducir/3`, bonus: `total` e `invertir` reescritas sobre él)

### Checkpoint 3: Proyecto Práctico

- [ ] Crear proyecto con `mix new`
- [ ] Leer archivo CSV con `File.stream!`
- [ ] Procesar datos con Stream/Enum
- [ ] Manejar errores con `{:ok, _}` / `{:error, _}`
- [ ] Escribir resultado a archivo

### Checkpoint 4: Concurrencia

- [ ] Implementar GenServer básico
- [ ] Crear árbol de supervisión
- [ ] Manejar fallos con "let it crash"

---

## Próximos Pasos

El plan ahora vive en el [ROADMAP](../../ROADMAP.md) (Fase 1) y se ejecuta con `/estudiar`.

1. **Inmediato:** 2 sesiones de diagnóstico (pattern matching, maps, funciones anónimas, Enum, módulos, recursión)
2. **Fase 1:** curso intermedio de Platzi + Hangman propio (Mix, MapSet, structs, tests, doctests, Behaviour, Agent) — cubre gran parte del Checkpoint 3
3. ~~**Práctica:** retos de recursión pura~~ ✅ Completado con `manifiesto-kepler` (2026-07-13)
4. **Material de días malos:** completar `pair/2` de `high-school-sweetheart` (#10) y los Exercism pendientes recomendados
5. **Refuerzo pendiente:** contrato de funciones de orden superior (qué recibe exactamente el `fn` que pasas como argumento) — costó 2 iteraciones en el bonus de manifiesto-kepler
6. **Refuerzo pendiente (Diagnóstico 1, 2026-12-30):** orden de comparación entre tipos (`number < atom < ... < bitstring`, por eso `"abc" <= 0` da `false`), guards de tipo en positivo (`is_number`) y precedencia de `and` sobre `or` en guards. Las comparaciones ya devuelven boolean: un `if` que devuelve `true`/`false` sobra.
