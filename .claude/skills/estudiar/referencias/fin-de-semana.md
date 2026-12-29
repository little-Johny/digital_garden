# Fin de semana y laboratorio (bloque de ~2 h)

El bloque del fin de semana tiene dos partes: **transferencia** (o laboratorio, el último fin de semana del mes) y **cierre semanal**.

## Transferencia (1 h 45)

Objetivo: usar lo de la semana en un contexto nuevo sin copiar código anterior. Es el indicador de dominio de `06-resources/learning-evaluation-guide.md`.

1. Leer en `registro.md` las sesiones de la semana y elegir el siguiente ítem `T` de `ROADMAP.md` cuya clase previa ya está marcada. Si ninguno aplica todavía, proponer un ejercicio de Exercism (modo 1 de practicar) o un mini-proyecto con los conceptos de la semana.
2. Proyecto: `01-languages/elixir/core/projects/sistema-vuelos/`. El dominio está en `diseno-dominio.md`. Si el hito no tiene guía en el `README.md`, escribirla según el modo 2 de `.claude/skills/practicar/SKILL.md` (historia, tareas con entrada y salida, criterios de terminado; el cómo lo decide el usuario).
3. El usuario resuelve; Claude revisa al final o cuando lo pida. El ítem `T` se marca cuando cumple los criterios de terminado del hito.

## Laboratorio de Claude Code (último fin de semana del mes, en lugar de la transferencia)

1. El usuario elige un tema de la lista "Laboratorio" de `ROADMAP.md`, o una novedad del mes de Claude Code.
2. Lee la documentación oficial del tema (docs de Claude Code o Anthropic Academy). Claude responde dudas como consultor.
3. Lo aplica a su propio sistema: el usuario escribe el cambio y Claude lo revisa. Piezas del sistema:
   - `.claude/skills/estudiar/` (esta skill)
   - `07-tools/claude-code/skills/` (skills globales `capturar` y `autopsia-pr`)
   - `.claude/hooks/tablero.exs` y `.claude/settings.json` (tablero)
   - `~/.claude/CLAUDE.md` (regla antes de cada PR)
4. Apunte con sus palabras en `07-tools/claude-code/`.
5. Marcar el tema en `ROADMAP.md`. Registro con modo `laboratorio`.

## Cierre semanal (15 min, al final del bloque)

1. **Datos:**
   - Líneas de la semana en `registro.md`.
   - `git log --since="7 days ago" --oneline`.
   - Cambios en `02-concepts/criterio/`.
   - Autopsias de la semana en `~/Dev/mono/notas/autopsias/`: contar y nombrar los patrones; su contenido se queda allá.
2. **Mostrar:** sesiones cumplidas sobre 6 planificadas, minutos, ítems del roadmap avanzados, patrones nuevos de criterio.
3. **Preguntar:** qué costó más, qué le enseñó el trabajo esta semana, qué ajustaría.
4. **Metas:** el usuario fija 3 metas para la semana siguiente.
5. **Escribir** en `registro.md`, bajo `## Cierres semanales`:

   ```
   ### Semana AAAA-Www
   - Sesiones: N/6 · Minutos: M
   - Avance: ...
   - Costó: ...
   - Metas: 1) ... 2) ... 3) ...
   ```

6. Si `~/Dev/mono/notas/` tiene cambios sin commit, proponer el commit ahí también (repo local sin remote).
7. Si el ritmo real queda por debajo del plan dos semanas seguidas, proponer recortar `ROADMAP.md`: menos ítems por semana con las mismas horas.
