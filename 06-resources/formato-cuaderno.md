# 📓 Formato del cuaderno

Formato fijo para tomar notas a mano en clase, de modo que Claude pueda transcribir la foto sin adivinar. `/estudiar` lo usa en el cierre de cada sesión.

## Encabezado (al empezar cada clase)

```
AAAA-MM-DD | FUENTE NN | tema
```

- **Fuentes:** `PLZ` (Platzi), `PRAG` (Pragmatic Studio), `MONO` (trabajo), `LIB` (libro o documentación).
- **NN:** número de la clase.
- Ejemplo: `2026-12-01 | PLZ 05 | MapSet`

## Marcadores (al inicio de la línea, en el margen)

| Marcador | Significa | Qué hace Claude con la línea |
|---|---|---|
| `*` | concepto clave, en una línea | te pide explicarlo sin mirar |
| `?` | duda o algo que no entendiste | responde breve; luego lo re-explicas tú |
| `EN` | palabra o frase en inglés (`EN word = significado`) | la pasa al [glosario de inglés](ingles/glosario.md) |
| `!` | trampa o error común | la convierte en pregunta de repaso |
| `>` | código corto (una línea `>` por línea de código) | lo transcribe tal cual |

Una línea sin marcador es nota libre: se transcribe pero no se procesa.

## Continuación y varias clases

- Si la clase sigue en otra hoja, escribe arriba `+ PLZ 05`.
- Si caben dos clases en una hoja, el encabezado nuevo las separa.

## Cierre de la clase

```
RESUMEN:
1. ...
2. ...
3. ...
```

Tres líneas escritas de memoria, con el video cerrado.

## Letra

- Una idea por línea.
- Código y términos técnicos en letra de imprenta (letras separadas), respetando mayúsculas y minúsculas: `MapSet.put/2`, no `mapset.put`.

## Foto

- De frente, con buena luz, la página completa.
- Una foto por página y en orden.
- Si algo no se lee, Claude escribe `[?ilegible]` y te pregunta.

## Ejemplo

```
2026-12-01 | PLZ 05 | MapSet
*  MapSet = colección sin duplicados
>  set = MapSet.new([1, 2, 2])
>  MapSet.member?(set, 2)
?  ¿MapSet guarda el orden de inserción?
EN  "duplicate" = repetido
!  MapSet.put con un elemento que ya existe no da error
RESUMEN:
1. MapSet guarda valores únicos
2. member?/2 pregunta si un valor está
3. Sirve para las letras ya usadas del Hangman
```
