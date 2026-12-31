# Diagnóstico 1 — pattern matching, maps y keyword lists, funciones anónimas
#
# Correr: elixir 05-projects/practice/diagnostico/01.exs
# Escribe el cuerpo de cada función (puedes agregar cláusulas). No toques los tests.

# ---------------------------------------------------------------------------
# Tarea 1 — Pattern matching en cláusulas
#
# Una tienda calcula el costo de envío según el tipo y el peso (en kg).
#   {:nacional, peso}      → {:ok, peso * 1000}
#   {:internacional, peso} → {:ok, peso * 3000 + 5000}
#   {:gratis, _cualquier}  → {:ok, 0}
#   peso <= 0 (nacional o internacional) → {:error, :peso_invalido}
#   cualquier otra cosa    → {:error, :tipo_invalido}
# ---------------------------------------------------------------------------
defmodule Envios do
  def costo({tipo, peso})
    when tipo in [:nacional, :internacional] and (peso <= 0 or not is_number(peso))  do
      {:error, :peso_invalido}
  end
  def costo({:nacional, peso}) do
    {:ok, peso * 1000}
  end
  def costo({:internacional, peso}) do
    {:ok, peso * 3000 + 5000}
  end
  def costo({:gratis, _any}) do
    {:ok, 0}
  end
  def costo(_) do
    {:error, :tipo_invalido}
  end
end

# ---------------------------------------------------------------------------
# Tarea 2 — Maps y keyword lists
#
# Perfil.crear/2 recibe un nombre y una keyword list de opciones.
#   :edad → por defecto nil
#   :pais → por defecto "CO"
#   cualquier otra opción se ignora
# Devuelve un map %{nombre: ..., edad: ..., pais: ...}
#
# Perfil.mayor_de_edad?/1 recibe un perfil (map):
#   edad >= 18 → true · edad menor o nil → false
# ---------------------------------------------------------------------------
defmodule Perfil do
  def crear(nombre, opts \\ []) do
    %{ nombre: nombre, edad: Keyword.get(opts, :edad, nil), pais: Keyword.get(opts, :pais, "CO") }
  end

  def mayor_de_edad?(%{ edad: nil}), do: false
  def mayor_de_edad?(%{ edad: edad}) do
    edad >= 18
  end
end

# ---------------------------------------------------------------------------
# Tarea 3 — Funciones anónimas (fn o &)
#
# Un formulario manda una lista de canales de notificación; solo se permiten
# los de la lista `permitidos`.
#   Validador.todos_validos?/2 → true solo si la lista NO está vacía y TODOS
#                                sus elementos están en `permitidos`
#   Validador.invalidos/2      → lista con los elementos que no están en
#                                `permitidos` (en el mismo orden)
# Usa al menos una función anónima (fn ... end o &) en esta tarea.
# ---------------------------------------------------------------------------
defmodule Validador do
  def todos_validos?([], _permitidos), do: false
  def todos_validos?(lista, permitidos) do
    Enum.all?(lista, fn x -> x in permitidos end)
  end

  def invalidos(lista, permitidos) do
    Enum.filter(lista, fn x -> x not in permitidos end)
  end
end

# ---------------------------------------------------------------------------
# Tests (no editar)
# ---------------------------------------------------------------------------
ExUnit.start()

defmodule Diagnostico1Test do
  use ExUnit.Case

  describe "Tarea 1 — Envios.costo/1" do
    test "nacional" do
      assert Envios.costo({:nacional, 2}) == {:ok, 2000}
    end

    test "internacional" do
      assert Envios.costo({:internacional, 2}) == {:ok, 11000}
    end

    test "gratis ignora el peso" do
      assert Envios.costo({:gratis, 50}) == {:ok, 0}
    end

    test "peso inválido" do
      assert Envios.costo({:nacional, 0}) == {:error, :peso_invalido}
      assert Envios.costo({:internacional, -3}) == {:error, :peso_invalido}
    end

    test "tipo inválido" do
      assert Envios.costo({:express, 2}) == {:error, :tipo_invalido}
      assert Envios.costo("nacional") == {:error, :tipo_invalido}
    end
  end

  describe "Tarea 2 — Perfil" do
    test "crear con valores por defecto" do
      assert Perfil.crear("Ana") == %{nombre: "Ana", edad: nil, pais: "CO"}
    end

    test "crear con opciones e ignorando las desconocidas" do
      assert Perfil.crear("Luis", edad: 30, pais: "MX", color: "azul") ==
               %{nombre: "Luis", edad: 30, pais: "MX"}
    end

    test "mayor_de_edad?" do
      assert Perfil.mayor_de_edad?(%{nombre: "A", edad: 18, pais: "CO"})
      refute Perfil.mayor_de_edad?(%{nombre: "B", edad: 17, pais: "CO"})
      refute Perfil.mayor_de_edad?(%{nombre: "C", edad: nil, pais: "CO"})
    end
  end

  describe "Tarea 3 — Validador" do
    @permitidos [:email, :sms, :push]

    test "todos válidos" do
      assert Validador.todos_validos?([:email, :push], @permitidos)
    end

    test "uno inválido hace fallar todo" do
      refute Validador.todos_validos?([:email, :fax], @permitidos)
    end

    test "lista vacía no es válida" do
      refute Validador.todos_validos?([], @permitidos)
    end

    test "invalidos devuelve los que sobran, en orden" do
      assert Validador.invalidos([:fax, :email, :paloma], @permitidos) == [:fax, :paloma]
      assert Validador.invalidos([:sms], @permitidos) == []
    end
  end
end
