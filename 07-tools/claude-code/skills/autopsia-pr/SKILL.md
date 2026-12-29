---
name: autopsia-pr
description: Autopsia de un PR con review. El usuario explica por qué cada comentario del reviewer señala un problema, y la lección queda como patrón de criterio. Invocar con /autopsia-pr <número o URL>, "autopsia del PR", "aprender del review".
---

# autopsia-pr

Convierte los comentarios de un review en lecciones de criterio. Ocurre en horario laboral, al atender el review y antes de responder a los reviewers. El usuario explica; Claude pregunta, valida y clasifica.

## Destinos

- **Garden (repo público, contenido genérico):**
  - `/Users/johny/Dev/personal/digital_garden/02-concepts/criterio/<patron>.md` (formato, índice y las 3 preguntas fijas en el `README.md` de esa carpeta)
  - `/Users/johny/Dev/personal/digital_garden/repaso.md`
  - `/Users/johny/Dev/personal/digital_garden/00-inbox/inbox.md`
  - `/Users/johny/Dev/personal/digital_garden/registro.md`
- **Notas (privadas, git local sin remote):**
  - `/Users/johny/Dev/mono/notas/autopsias/AAAA-MM-DD-pr-<n>.md`
  - tabla de `/Users/johny/Dev/mono/notas/autopsias/README.md`

## Paso 1 — Traer el review

Con `gh`, sobre el repo del argumento o el actual:

- `gh pr view <n> --json title,body,files,url,author`
- `gh api repos/<owner>/<repo>/pulls/<n>/reviews`
- `gh api repos/<owner>/<repo>/pulls/<n>/comments` (incluye `path`, `line` y `diff_hunk`)
- `gh api repos/<owner>/<repo>/issues/<n>/comments`

Quedarse con los comentarios de personas (sin bots como `linear` o `claude[bot]`). Las respuestas del autor del PR sirven de contexto. Agrupar por hilo.

## Paso 2 — Lista de hallazgos

Mostrarlos numerados, con una línea en español sobre **qué** señala cada uno; el **por qué** lo explica el usuario en el paso 3. Orden: primero los que cambian comportamiento, al final los nits de estilo, convención o historia de commits. Si hay más de 6 sustantivos, el usuario elige cuáles trabajar hoy; los demás quedan listados en la nota privada.

## Paso 3 — Recuperación, uno por uno

Para cada hallazgo elegido:

1. Preguntar: "¿Por qué esto es un problema? ¿Qué habría pasado en producción?"
2. El usuario responde con sus palabras. Claude valida: correcto, incompleto o equivocado. Si falta algo: pregunta guía → pista conceptual → explicación después de 2 intentos.
3. Preguntar: "¿Cuál de las 3 preguntas fijas lo habría atrapado?" Si ninguna, anotar el hallazgo como candidato a pregunta de autorrevisión nueva.
4. Clasificar en un patrón de la tabla de `criterio/README.md` o proponer uno nuevo.

El paso termina cuando cada hallazgo elegido tiene una explicación del usuario validada y un patrón asignado.

## Paso 4 — Guardar

- **Patrón** (`criterio/<patron>.md`; si no existe, crearlo con el formato del README y agregar su fila a la tabla):
  - "En mis palabras": la explicación del usuario tal cual (solo ortografía).
  - "Cómo se ve el bug": ejemplo genérico inventado en otro dominio (una tienda, una biblioteca), corto, que muestre el bug.
  - "Cómo lo corregiría": lo escribe el usuario en prosa.
  - "Pregunta de autorrevisión": una pregunta concreta para revisar el diff de un PR futuro; también va en la tabla del README.
  - "Visto en": `- AAAA-MM-DD · autopsia (trabajo)`, sin número de PR, repo ni nombres.
- **Repaso:** 1–2 preguntas por patrón en `repaso.md` (`c1`, fecha de mañana).
- **Inbox:** `- [ ] AAAA-MM-DD · trabajo · caza de bugs: <patrón>`, para el próximo calentamiento.
- **Registro:** `- AAAA-MM-DD | autopsia | <minutos> | <patrones>`.
- **Nota privada** `autopsias/AAAA-MM-DD-pr-<n>.md`: URL, y por cada hallazgo `archivo:línea`, resumen, explicación del usuario, patrón y la lección de dominio. Agregar la fila a la tabla de `autopsias/README.md`: fecha, PR, hallazgos sustantivos, nits, rondas de review (reviews enviados por personas) y patrones.

## Paso 5 — Responder al reviewer (opcional)

Si el usuario va a responder, primero escribe él su razonamiento (en español o inglés). Claude corrige la redacción y el inglés, y explica cada error de inglés en una línea. El razonamiento es siempre el del usuario.

Los commits los propone `/estudiar` (garden) y el cierre semanal (notas).
