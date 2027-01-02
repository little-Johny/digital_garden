---
name: estudiar
description: Sesión diaria de estudio del digital garden. Arma la sesión del día según ROADMAP, registro, repaso e inbox, y elige el modo (normal, día malo, diagnóstico, fin de semana, laboratorio, reinicio). Invocar con /estudiar, "vamos a estudiar", "sesión de estudio", "hoy tengo poco tiempo" o "día malo", "repasar", "cierre semanal".
---

# estudiar

Entrada única de la sesión diaria. El usuario aprende a la antigua: escribe todo el código y todas las explicaciones. Claude arma la sesión, pregunta, verifica y da pistas graduadas. Por dentro usa los modos 3 y 4 de `.claude/skills/practicar/SKILL.md`, las convenciones de `.claude/skills/scaffold-note/SKILL.md` y la cola de `repaso.md`.

## Reglas

- **Lo escribe el usuario:** el código, las explicaciones y la base de los apuntes. Claude pregunta, señala y verifica. Pistas graduadas solo si las pide: pregunta guía → pista conceptual (qué apunte revisar) → orientación de enfoque. Si pide ver una solución, mostrarla al final como ilustración (regla del `CLAUDE.md`).
- **Repo público:** todo lo que se escribe aquí es genérico. Código, lógica de negocio, rutas o datos del trabajo van a `~/Dev/mono/notas/`.
- **Hangman clonado:** `01-languages/elixir/core/projects/hangman-clonado/` es código de otra persona. Las pistas salen de los apuntes y la documentación, y el Hangman del usuario se revisa por sí mismo, sin compararlo con ese.
- **Tiempo:** cada bloque tiene minutos. Cuando un bloque se pasa, avisar y proponer cortar o mover lo que falta a la próxima sesión.
- Español. Commits con confirmación, formato del `CLAUDE.md`.

## Paso 0 — Estado y modo

1. Leer: `ROADMAP.md` (fase en curso y su siguiente ítem), las últimas ~10 líneas de `registro.md`, las vencidas de `repaso.md` (fecha ≤ hoy), los `- [ ]` de `00-inbox/inbox.md`, `01-languages/elixir/progress.md` y la fecha con `date "+%F %A"`.
2. Elegir el modo con la primera regla que aplique:
   1. El usuario lo pidió → ese modo.
   2. 3 o más días hábiles (L–V) seguidos sin sesión en `registro.md` (sin contar `autopsia`) → **reinicio**.
   3. Hay ítems `Diagnóstico` sin marcar en la fase en curso → **diagnóstico**.
   4. Sábado o domingo → **fin de semana**; si es el último fin de semana del mes (hoy + 7 días cae en otro mes) → **laboratorio**. Si ya hay sesión registrada ese fin de semana, preguntar.
   5. Lo demás → **normal**. Los jueves, el contenido es SQL.
3. Presentar el plan en 3–5 líneas (modo, bloques con minutos, ítem del roadmap) y esperar el OK o un ajuste.

## Modo normal (~60 min)

1. **Calentamiento (10).** Un ejercicio corto de un tema de días anteriores, distinto al de hoy. Prioridad: vencidas de `repaso.md` → captura del inbox que sirva de ejercicio → tema de semanas anteriores. Formatos: predicción de salida (verificar con `elixir -e`), bug corto (modo 3 de practicar, 5–15 líneas, 1 bug), función de 5 líneas o menos, pregunta conceptual. Actualizar las cajas según las reglas de `repaso.md`.
2. **Clase (20–25).** El usuario ve la clase del siguiente ítem (`PLZ NN`; jueves `SQL NN`) y anota con el formato de `06-resources/formato-cuaderno.md`. Claude espera; si surge una duda, responde como consultor con ejemplos ajenos al Hangman.
3. **Proyecto (20).** El usuario aplica el concepto de la clase:
   - Elixir: su Hangman en `05-projects/elixir/hangman/`, que él crea con `mix new` en PLZ 02. Claude revisa como reviewer y verifica con `mix test`. **Regla de avance:** `PLZ NN` se marca solo cuando la pieza de esa clase funciona en su Hangman.
   - Jueves: consultas propias sobre la base del curso o de pgexercises, en `05-projects/practice/sql/`. Consultas sobre la base del trabajo → `~/Dev/mono/notas/sql/`.
4. **Cierre (10).** Seguir "Cierre con cuaderno".

## Cierre con cuaderno (modos normal y diagnóstico)

1. Pedir la foto o las fotos de las páginas de hoy (ruta o imagen pegada). Si no hay notas, el usuario escribe 3 líneas de memoria y se pasa al paso 4.
2. **Transcribir** literal, siguiendo `06-resources/formato-cuaderno.md`, a `00-inbox/cuaderno/AAAA-MM-DD-FUENTE-NN.md`. Cada palabra dudosa queda como `[?ilegible]` y se le pregunta al usuario antes de seguir.
3. **Recuperación.** Por cada línea `*` y `?`, el usuario explica sin mirar el cuaderno. Claude señala errores u omisiones con una pregunta o pista y el usuario corrige. En las `?`, Claude responde breve como consultor y luego el usuario lo re-explica con sus palabras. Termina cuando cada `*` y `?` tiene una explicación del usuario sin errores pendientes.
4. **Guardar:**
   - Explicaciones del usuario → apunte del concepto en `01-languages/<lang>/core/fundamentals/` (si no existe, crearlo con las convenciones de scaffold-note). Un solo texto por concepto: parte de su redacción e integra las correcciones sin marcarlas. Lo que falló va a `repaso.md`.
   - Líneas `EN` → `06-resources/ingles/glosario.md`.
   - 2–3 preguntas de repaso por concepto, y una por cada `!` → `repaso.md` (`c1`, fecha de mañana, con la fuente).
5. **Inbox** (si queda tiempo; si no, va al próximo calentamiento): cada `- [ ]` se convierte en pregunta de repaso, en ítem para estudiar o en una respuesta rápida del usuario. Marcarlo `[x]` y moverlo al historial.

## Modo día malo (10–30 min)

Preguntar cuántos minutos hay. Solo repaso: vencidas de `repaso.md` (las que quepan) + una predicción de salida o un bug corto. Cuenta como día cumplido.

## Modo reinicio

Mostrar los días sin sesión en una línea, sin reproches, y proponer 20–30 min: repaso de lo último visto + retomar el ítem pendiente del roadmap. La meta del día es volver al hábito. Si el ritmo real no da para el plan, proponer recortar `ROADMAP.md`.

## Modo diagnóstico (2 sesiones antes del curso)

- **Sesión 1:** pattern matching, maps y keyword lists, funciones anónimas.
- **Sesión 2:** Enum y pipe, módulos, recursión.

6–8 ítems por sesión que mezclan predicción de salida (modo 4 de practicar), preguntas conceptuales y un bug corto, con dificultad según `progress.md`. Cada fallo → pregunta en `repaso.md` (`c1`) y nota de refuerzo en `progress.md` (con confirmación). Al final, marcar `Diagnóstico N` en `ROADMAP.md`. Cierre: "Cierre con cuaderno" si hubo notas; si no, 3 líneas de memoria.

## Fin de semana y laboratorio

Leer y seguir `referencias/fin-de-semana.md`.

## Al terminar (todos los modos)

1. Agregar la línea en `registro.md`, sección `## Sesiones`: `- AAAA-MM-DD | modo | minutos | tema`.
2. Marcar en `ROADMAP.md` lo completado.
3. Mini-review en 2 frases: qué salió bien y qué reforzar.
4. Proponer un commit con todo lo pendiente del garden (incluye capturas y autopsias de días anteriores) y esperar confirmación.
