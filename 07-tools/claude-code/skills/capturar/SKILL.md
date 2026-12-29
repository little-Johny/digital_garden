---
name: capturar
description: Captura rápida de algo para estudiar después, desde cualquier repo. Guarda el concepto genérico en el inbox del digital garden y la lógica de negocio del trabajo en las notas privadas. Invocar con /capturar, "captura esto", "anota esto para estudiar".
---

# capturar

Captura de un minuto o menos. Solo guarda; el estudio ocurre después, en `/estudiar`.

## Destinos

- **Garden (repo público):** `/Users/johny/Dev/personal/digital_garden/00-inbox/inbox.md`, sección `## ⏳ Pendientes de procesar`.
- **Notas del trabajo (privadas, git local sin remote):** `/Users/johny/Dev/mono/notas/inbox.md`, sección `## Pendientes`.

## Pasos

1. **Texto:** el argumento. Sin argumento, pedirlo en una línea.
2. **Contexto:** repo actual (`basename "$(git rev-parse --show-toplevel)"`), rama, y el archivo o función que se esté viendo en la conversación.
3. **Separar** la captura en dos partes (puede tener solo una):
   - **Concepto:** la idea técnica genérica detrás (feature del lenguaje, librería, SQL, patrón, herramienta, palabra en inglés), reescrita con vocabulario público: nombres de librerías y del lenguaje sí; módulos, rutas, clientes, proveedores, datos o IDs del trabajo, no. Ejemplo: "¿Por qué `Ecto.Multi` revierte todo si falla un paso?".
   - **Negocio:** lógica del dominio del trabajo, flujos, reglas, módulos o datos concretos.
4. **Escribir:**
   - Concepto → garden: `- [ ] AAAA-MM-DD · <origen> · <concepto>`. Origen: `trabajo` si el repo está bajo `/Users/johny/Dev/mono/` o `/Users/johny/orca/workspaces/`; `clase` si viene de un curso; si no, el nombre del repo. Palabras en inglés con prefijo `EN`.
   - Negocio → notas: `- [ ] AAAA-MM-DD · <repo>@<rama> · <texto con contexto>` (puede incluir rutas, módulos y `archivo:línea`).
   - Si hay duda sobre si algo es interno, va a notas.
   - Si el archivo destino no existe, crearlo con su título y la sección de pendientes.
5. **Confirmar** en una línea por destino, con el texto exacto guardado: `garden ← "…"` · `notas ← "…"`.
6. **Volver** a la tarea en curso. Si el usuario quiere la respuesta ya, explicar breve como consultor; la captura queda igual para repasarla.

Los commits los propone `/estudiar` (garden) y el cierre semanal (notas).
