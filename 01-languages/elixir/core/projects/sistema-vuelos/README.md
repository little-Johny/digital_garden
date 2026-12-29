# Sistema de Gestión de Vuelos — Práctica guiada

Proyecto de práctica en Elixir. El **diseño de dominio** (entidades, estados, reglas) vive en
[`diseno-dominio.md`](./diseno-dominio.md). Este README es la **guía de hitos**: cada hito es un
mini-reto estilo Exercism que tú resuelves (Claude solo coachea y revisa).

El proyecto crece por capas: **núcleo puro** → OTP → persistencia → interfaz.

---

## Hito 1 — Los cimientos: entidades sin dependencias

### Contexto

Toda aerolínea empieza por lo que *no se mueve solo*: los aeropuertos que conecta, los aviones
de su flota y los asientos de cada avión. Ninguna de estas tres cosas necesita conocer a las
demás para existir — son los **cimientos** del dominio. Por eso empezamos por ellas: no dependen
de nadie, así que son el lugar natural para dar el primer paso en código.

Tu trabajo en este hito es **traducir tres entidades del diseño a structs de Elixir**: `Airport`,
`Aircraft` y `Seat`. Nada de lógica todavía — solo las *formas* de los datos.

### Tareas

Consulta los campos de cada entidad en [`diseno-dominio.md`](./diseno-dominio.md) (§1.4, §1.2, §1.3).

1. **`Airport`** — define el struct con sus campos (§1.4). Debe poder construirse así:
   ```elixir
   %Airport{iata_code: "BOG", name: "El Dorado", city: "Bogotá", country_code: "CO"}
   ```

2. **`Aircraft`** — define el struct con sus campos (§1.2):
   ```elixir
   %Aircraft{id: 1, registration: "HK-1234", model: "A320"}
   ```

3. **`Seat`** — define el struct con sus campos (§1.3):
   ```elixir
   %Seat{id: 1, aircraft_id: 1, code: "14C", class: :economy}
   ```

> Recuerda del diseño: `Seat` **no** lleva `status` (la ocupación es derivada) y `Aircraft`
> **no** lleva `seat_count` (se deriva contando asientos). No agregues campos que el diseño quitó.

### Pistas de decisión (tú eliges)

- ¿Qué campos deberían ser **obligatorios** al crear una entidad? (piensa en la identidad)
- ¿Algún campo se beneficia de un **valor por defecto**?

### Conceptos que practica

- **Structs** (`defstruct`) — concepto nuevo. Apunte por crear en `core/fundamentals/`.
- **Módulos** — [`modules.md`](../../fundamentals/modules.md)
- (opcional) **Typespecs** — [`typespecs.md`](../../fundamentals/typespecs.md): puedes tipar cada struct con `@type t`.

### Criterios de terminado

- [ ] Los tres structs compilan sin errores.
- [ ] Cada uno se puede instanciar con los campos del diseño.
- [ ] `Seat` no tiene `status`; `Aircraft` no tiene `seat_count`.
- [ ] (Bonus) Campos de identidad marcados como obligatorios.
- [ ] (Bonus) Cada struct con su `@type t` documentado.

---

## Hitos siguientes (esbozo)

- **Hito 2** — Entidades que combinan las anteriores: `Flight`, `Fare`, `Passenger`, `User`, `Booking`, `BoardingPass`.
- **Hito 3** — Primeras funciones puras y reglas de negocio (§3): validaciones que devuelven `{:ok, _}` / `{:error, _}`.
- **Hito 4** — Migrar a proyecto Mix con tests (ExUnit).
