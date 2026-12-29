# 📥 Inbox (Bandeja de Entrada)

> **Objetivo:** Capturar rápido sin preocuparse por el formato final.
> **Cómo entra:** `/capturar` desde cualquier repo (solo el concepto genérico; la lógica de negocio del trabajo va a las notas privadas).
> **Cómo sale:** `/estudiar` procesa los pendientes en el calentamiento o en el cierre y los mueve al historial.
> **Transcripciones del cuaderno:** `00-inbox/cuaderno/`.

---

## ⏳ Pendientes de procesar

- [ ] 2026-12-24 · trabajo · ¿Qué pasa si el dato viene vacío o con un valor inválido? Validar una lista con "alguno es válido" (`Enum.any?`) en vez de "todos son válidos" (`Enum.all?`): la lista vacía falla, pero una lista con un valor válido y otro basura pasa y la basura se guarda; además el mensaje de error promete algo que el código no chequea
- [ ] 2026-12-22 · trabajo · PR sin autorrevisión: índice en la columna de una consulta que corre una vez por lote (mono-banking #3305)
- [ ] 2026-12-21 · trabajo · ¿Cómo analizar "qué pasa si falla a la mitad"? Operaciones fuera de transacción: `CREATE INDEX CONCURRENTLY` que falla deja un índice INVALID, y `create_if_not_exists` de Ecto lo salta al reintentar
- [ ] 2026-12-21 · trabajo · ¿Qué significa "correr dos veces" para una lectura? Idempotencia de lecturas y paginación por OFFSET que se desplaza cuando entran filas nuevas entre páginas
Formato: `- [ ] AAAA-MM-DD · origen · texto` (origen: `trabajo`, `clase` o nombre del repo; prefijo `EN` para inglés).

- [ ] 2026-12-03 · trabajo · Ship / Show / Ask: estrategia de code review por PR. Ship = mergear sin review; Show = mergear y que el equipo revise después; Ask = esperar el review antes de mergear. ¿Cómo decido cuál le toca a un PR?
- [ ] 2026-12-02 · trabajo · ¿Qué hace `Ecto.Changeset.cast/3`? Filtra los campos permitidos, convierte los params (strings de un form) al tipo declarado y solo pone en `changes` los valores que difieren de la base (`data`). ¿Qué pasa si la base ya trae el valor que el usuario escribe?
- [ ] 2026-12-02 · trabajo · HTML `<input>`: diferencia entre `value` (texto real, editable, se envía al hacer submit) y `placeholder` (pista gris, solo visible con el campo vacío, nunca se envía). ¿Cuándo usar placeholder para mostrar un valor heredado o por defecto?
- [ ] 2026-12-02 · trabajo · ¿Por qué `Decimal.new("1000.00") == "1000.00"` da `false` en Elixir? `==` compara la estructura: un struct `%Decimal{}` nunca es igual a un string. Y entre dos decimales, ¿por qué usar `Decimal.equal?/2` en vez de `==` (`Decimal.new("1.0") == Decimal.new("1.00")`)?
- [ ] 2026-12-03 · trabajo · Elixir: operador de captura `&` (`&{&1, f(&1)}` es atajo de `fn x -> {x, f(x)} end`; `&1` es el primer argumento). ¿Cuándo conviene `&` y cuándo `fn`? Y `Map.new/2`: recibe un enumerable y una función que devuelve `{clave, valor}`.
- [ ] 2026-12-03 · trabajo · Elixir: pattern matching en las cláusulas de una función (`[]` = lista vacía, `[x]` = exactamente un elemento, `_xs` = cualquier cosa) y por qué importa el orden de las cláusulas. ¿Qué significa el prefijo `_` en una variable (`_configuration`): se recibe pero no se usa?
- [ ] 2026-12-03 · trabajo · Phoenix LiveView: qué es el `socket` (`%Phoenix.LiveView.Socket{assigns: ...}`), cómo `assign/2` cambia el estado, cómo `handle_info`/`handle_event` reciben y devuelven `{:noreply, socket}`, y por qué el template (`@key`) se vuelve a renderizar solo con lo que cambió.
- [ ] 2026-12-03 · trabajo · Surface (librería sobre Phoenix LiveView): qué es un archivo `.sface` (template colocado junto al `.ex` del mismo nombre), sintaxis `{expr}` y componentes como `<Form>`/`<TextInput>`. ¿En qué se diferencia de `.heex`?
- [ ] 2026-12-03 · trabajo · Gettext: el `msgid` (texto en inglés en el código) es la clave; cada idioma tiene su `.po` con el `msgstr` traducido; `mix gettext.extract` arma el `.pot` buscando las llamadas `gettext(...)`. ¿Qué se muestra si falta la traducción?
- [ ] 2026-12-03 · trabajo · Sumar sobre una lista que puede traer elementos repetidos (por ejemplo, filas de un log) duplica el total. ¿Cuándo conviene deduplicar (`Enum.uniq/1`) y cuándo garantizar la unicidad en el origen (índice único, flujo que no puede repetir)?
- [ ] 2026-12-03 · trabajo · Elixir "let it crash": sin `rescue`/`try`, una excepción de `Repo` sube y tumba el LiveView (página de error) o el proceso que lo llamó. ¿Cuándo es mejor dejarla subir que caer en un valor por defecto que podría mostrar datos falsos?
- [ ] 2026-12-14 · trabajo · Review sin razonamiento propio (Karen, PR #2984): un efecto que corre después del commit (provisionar crons que leen una configuración global) falló tarde y dejó el estado a medias. ¿Qué precondiciones de los pasos posteriores al commit conviene validar antes de escribir, y cuándo es mejor fallar que crear la dependencia con valores por defecto?

---

## ✅ Historial / Procesado

(Opcional: Mueve aquí lo que ya clasificaste si te da miedo borrarlo, o simplemente bórralo)

- [x] Git: comandos de integración y visualización (Procesado 2026-07-06) -> `07-tools/git/integration-and-history.md`
- [x] Elixir: Bits y Composición (Procesado 2026-07-06) -> ya estaba documentado en `01-languages/elixir/core/fundamentals/operators.md` (Bitwise) y `functions.md` (pipe); no se creó archivo nuevo
- [x] Symlinks (Procesado 2026-07-06) -> `02-concepts/symlinks.md`
- [x] Makefile (Procesado 2026-07-06) -> `07-tools/make/makefile.md` (esqueleto con pendientes por completar)
- [x] Introducción a Elixir (Lasagna Exercise) (Procesado 2026-01-26) -> `01-languages/elixir/core/fundamentals/basics.md`
- [x] Keyword Lists & Maps (Procesado 2025-11-30) -> `associative-data-structures.md`, `pattern-matching.md`
