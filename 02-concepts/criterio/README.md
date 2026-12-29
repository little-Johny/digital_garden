# 🧭 Criterio

Catálogo de patrones de criterio aprendidos de reviews reales (vía `/autopsia-pr`). Cada patrón tiene su archivo con la explicación en mis palabras, un ejemplo genérico del bug y una pregunta de autorrevisión.

Contenido genérico: este repo es público, así que aquí no va código, nombres ni datos del trabajo.

## Las 3 preguntas fijas (antes de cada PR)

1. ¿Qué pasa si corre dos veces?
2. ¿Qué pasa si falla a la mitad?
3. ¿Qué pasa si el dato no existe, viene vacío, nil o duplicado?

Antes de crear un PR, Claude hace estas 3 y hasta 2 preguntas de autorrevisión de la tabla de abajo, las que apliquen al diff.

## Patrones

| Patrón | Archivo | Pregunta de autorrevisión |
|---|---|---|

Vistos en reviews anteriores, pendientes de autopsia: idempotencia, atomicidad, lectura-escritura (carreras y caché), manejo de errores, máquinas de estado, bordes de SQL, tests de bordes, convenciones e historia de commits.

## Formato de un patrón

Archivo `<patron>.md` en kebab-case (ej. `idempotencia.md`):

```markdown
# <Patrón>

## En mis palabras
(mi explicación, tal cual)

## Cómo se ve el bug
(ejemplo genérico inventado, de otro dominio)

## Cómo lo corregiría
(en mis palabras)

## Pregunta de autorrevisión
- ¿...?

## Visto en
- AAAA-MM-DD · autopsia (trabajo)
```

Al crear un patrón nuevo, agregar su fila a la tabla de arriba.
