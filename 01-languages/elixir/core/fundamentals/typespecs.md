# Typespecs (@spec, @type, @typedoc)

## 1. Introducción

**¿Qué es?**
Anotaciones para documentar los tipos de datos que las funciones reciben y retornan. A diferencia de TypeScript o los type hints de PHP, **no se verifican en ejecución ni en compilación**: Elixir sigue siendo dinámico. Son documentación estructurada que entienden las herramientas (ExDoc, el editor, Dialyzer).

**¿Para qué sirve?**
- Documentar el contrato de una función sin prosa ambigua.
- Alimentar el autocompletado y los hints del editor.
- Permitir análisis estático con Dialyzer (detecta contradicciones entre spec y código).

## 2. Conceptos Clave

- **`@spec`:** anota una función. Va justo encima del `def`. Formato: `@spec nombre(tipo_arg1, tipo_arg2) :: tipo_retorno`.
- **`@type`:** define un tipo con nombre reutilizable en el módulo (y desde afuera como `MiModulo.mi_tipo()`). Es la respuesta a "no quiero repetir este tipo en cada spec".
- **`@typedoc`:** descripción en prosa del `@type`, igual que `@doc` para funciones.
- **`@typep` / `@opaque`:** variantes privada y opaca de `@type` (pendiente de profundizar).
- **Argumentos nombrados:** `@spec total(manifiest :: manifiesto()) :: integer()` — el nombre antes de `::` es cosmético, solo documentación. No existe un "spec global por nombre de argumento": lo que se comparte entre specs es el *tipo*, no el argumento.

### Tipos básicos frecuentes

| Tipo | Significado |
|---|---|
| `integer()`, `number()`, `boolean()`, `atom()`, `any()` | escalares / comodín |
| `String.t()` | string (binario UTF-8); así lo expone el módulo `String` con su propio `@type` |
| `[integer()]` o `list(integer())` | lista de enteros |
| `{String.t(), integer()}` | tupla con forma fija |
| `(any() -> boolean())` | **función** de un argumento (ej. un predicado) |
| `(any(), any() -> any())` | función de dos argumentos (ej. un combinador de reduce) |

⚠️ `function()` existe pero es flojo: no dice aridad ni tipos. Preferir la forma `(args -> retorno)`.

## 3. Ejemplos de Código

### Sintaxis Básica

```elixir
@spec duplicar(integer()) :: integer()
def duplicar(n), do: n * 2
```

### Caso de Uso Real — tipo de dominio con nombre

```elixir
defmodule Manifiesto do
  @typedoc "Lista de suministros como tuplas {nombre, cantidad}"
  @type manifiesto :: [{String.t(), integer()}]

  @spec total(manifiest :: manifiesto()) :: integer()
  def total(manifiest), do: # ...

  @spec filtrar(manifiest :: manifiesto(), predicado :: (any() -> boolean())) :: manifiesto()
  def filtrar(manifiest, predicado), do: # ...
end
```

## 4. Buenas Prácticas (Do's & Don'ts)

- ✅ **Hacer:** definir `@type` con nombre para los tipos del dominio que se repiten (el patrón `String.t()`, `Enum.t()` del ecosistema).
- ✅ **Hacer:** tipos *honestos* — si la función opera sobre cualquier lista, el spec dice `list()`, no el tipo de dominio. Restringir en papel lo que el código permite es mentirle al lector.
- ✅ **Hacer:** que el nombre cosmético del argumento y su tipo cuenten la misma historia (`manifiest :: list()` genera disonancia).
- ❌ **Evitar:** `function()` cuando se conoce la forma de la función esperada.
- ⚠️ **Gotchas:** `mi_tipo()()` (paréntesis dobles) es `TypespecError`; los specs no fallan en runtime aunque les pases cualquier cosa — la verificación requiere Dialyzer; funcionan igual en `.ex` y `.exs`.

## 5. Relacionado

- [Módulos](./modules.md) — los typespecs son atributos de módulo
- [Funciones](./functions.md) — tipos de funciones anónimas en specs
- [Tipos de datos](./data-types.md) — los tipos base que los specs describen

## 6. Referencias Externas

- [Typespecs — documentación oficial](https://hexdocs.pm/elixir/typespecs.html)
- [Dialyxir (Dialyzer para Mix)](https://github.com/jeremyjh/dialyxir)

-----

## 🏋️ Practicado en

- [city-office (#13)](../../exercism/city-office/README.md) — primeros `@spec` y `@doc`
- [manifiesto-kepler (proyecto)](../projects/manifiesto-kepler/README.md) — `@type` de dominio, tipos de función `(any() -> boolean())`, criterio de honestidad de tipos
