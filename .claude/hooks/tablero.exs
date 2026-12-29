# Tablero de estudio del digital garden.
#
# Lo ejecuta el hook SessionStart de `.claude/settings.json` al abrir Claude Code
# en el garden. Lee registro.md, repaso.md, 00-inbox/inbox.md y ROADMAP.md, y
# escribe en stdout el JSON que Claude Code espera de un hook:
#
#   systemMessage      -> el tablero que ve el usuario al abrir la sesión
#   additionalContext  -> el mismo tablero, como contexto para Claude
#
# Probar a mano:            elixir .claude/hooks/tablero.exs
# Probar con otra fecha:    TABLERO_HOY=2026-12-03 elixir .claude/hooks/tablero.exs

defmodule Tablero do
  @patron_registro ~r/^- (\d{4}-\d{2}-\d{2}) \| ([\w-]+) \| (\d+) \| (.*)$/
  @patron_repaso ~r/^- \[c[1-5] · (\d{4}-\d{2}-\d{2})\]/u

  def armar(root, hoy) do
    sesiones = leer_registro(root)

    [
      linea_racha(sesiones, hoy),
      linea_pendientes(root, hoy),
      linea_siguiente(root, hoy)
      | alerta(sesiones, hoy)
    ]
    |> Enum.join("\n")
  end

  # --- Registro y racha ---

  # Las autopsias ocurren en horario laboral: quedan en el registro pero no
  # cuentan como sesión de estudio.
  defp leer_registro(root) do
    root
    |> leer("registro.md")
    |> Enum.flat_map(fn linea ->
      with [_, fecha, modo, minutos, tema] <- Regex.run(@patron_registro, linea),
           {:ok, fecha} <- Date.from_iso8601(fecha) do
        [%{fecha: fecha, modo: modo, minutos: String.to_integer(minutos), tema: String.trim(tema)}]
      else
        _ -> []
      end
    end)
    |> Enum.reject(&(&1.modo == "autopsia"))
  end

  defp linea_racha([], _hoy), do: "racha: 0 días · aún no hay sesiones registradas"

  defp linea_racha(sesiones, hoy) do
    dias = MapSet.new(sesiones, & &1.fecha)
    ultima = sesiones |> Enum.sort_by(& &1.fecha, Date) |> List.last()

    "racha: #{racha(dias, hoy)} días · última: #{cuando(ultima.fecha, hoy)} (#{ultima.modo}, #{ultima.tema})"
  end

  # Cuenta hacia atrás desde hoy. Hoy sin sesión no corta (el día sigue abierto),
  # un fin de semana suma si hay sesión y no corta si no la hay, y un día hábil
  # sin sesión corta la racha.
  defp racha(dias, hoy) do
    hoy
    |> Stream.iterate(&Date.add(&1, -1))
    |> Enum.reduce_while(0, fn dia, total ->
      cond do
        MapSet.member?(dias, dia) -> {:cont, total + 1}
        dia == hoy or fin_de_semana?(dia) -> {:cont, total}
        true -> {:halt, total}
      end
    end)
  end

  defp cuando(fecha, hoy) do
    case Date.diff(hoy, fecha) do
      0 -> "hoy"
      1 -> "ayer"
      n when n > 1 -> "hace #{n} días"
      _ -> Date.to_iso8601(fecha)
    end
  end

  defp alerta([], _hoy), do: []

  defp alerta(sesiones, hoy) do
    ultima = sesiones |> Enum.map(& &1.fecha) |> Enum.max(Date)

    case habiles_entre(ultima, hoy) do
      0 -> []
      1 -> ["ojo: 1 día hábil sin sesión. Nunca dos seguidos: hoy cuenta aunque sea un día malo."]
      2 -> ["ojo: 2 días hábiles sin sesión. Hoy toca volver, aunque sea un día malo."]
      n -> ["#{n} días hábiles sin sesión: /estudiar te propone un reinicio corto."]
    end
  end

  # Días hábiles (L–V) estrictamente entre las dos fechas.
  defp habiles_entre(desde, hasta) do
    if Date.diff(hasta, desde) <= 1 do
      0
    else
      Date.range(Date.add(desde, 1), Date.add(hasta, -1))
      |> Enum.reject(&fin_de_semana?/1)
      |> length()
    end
  end

  # --- Inbox y repaso ---

  defp linea_pendientes(root, hoy) do
    inbox = root |> leer("00-inbox/inbox.md") |> Enum.filter(&String.starts_with?(&1, "- [ ] "))
    del_trabajo = Enum.count(inbox, &String.contains?(&1, "· trabajo ·"))

    vencidas =
      root
      |> leer("repaso.md")
      |> Enum.count(fn linea ->
        with [_, fecha] <- Regex.run(@patron_repaso, linea),
             {:ok, fecha} <- Date.from_iso8601(fecha) do
          Date.compare(fecha, hoy) != :gt
        else
          _ -> false
        end
      end)

    "inbox: #{length(inbox)} pendientes (#{del_trabajo} del trabajo) · repaso vencido: #{vencidas}"
  end

  # --- Roadmap ---

  defp linea_siguiente(root, hoy) do
    if laboratorio?(hoy) do
      "hoy: laboratorio de Claude Code (elige el tema en ROADMAP.md)"
    else
      pendientes = root |> leer("ROADMAP.md") |> pendientes_fase_en_curso()
      buscar = fn seccion -> Enum.find_value(pendientes, fn {s, texto} -> s == seccion && texto end) end

      case buscar.(seccion_del_dia(hoy)) || buscar.(:elixir) || primero(pendientes) do
        nil -> "roadmap: sin ítems pendientes en la fase en curso"
        texto -> "siguiente: #{texto}"
      end
    end
  end

  # Ítems `- [ ]` de la sección `## ... (en curso)`, en orden y etiquetados con su
  # subsección (`### ...`).
  defp pendientes_fase_en_curso(lineas) do
    {_, _, pendientes} =
      Enum.reduce(lineas, {false, :elixir, []}, fn linea, {en_curso, seccion, acc} ->
        cond do
          String.starts_with?(linea, "## ") ->
            {String.contains?(linea, "(en curso)"), :elixir, acc}

          String.starts_with?(linea, "### ") ->
            {en_curso, seccion_de(linea), acc}

          en_curso and String.starts_with?(linea, "- [ ] ") ->
            {en_curso, seccion, [{seccion, String.replace_prefix(linea, "- [ ] ", "")} | acc]}

          true ->
            {en_curso, seccion, acc}
        end
      end)

    Enum.reverse(pendientes)
  end

  defp seccion_de(titulo) do
    cond do
      titulo =~ "SQL" -> :sql
      titulo =~ "Transferencia" -> :fin_de_semana
      titulo =~ "Criterio de salida" -> :salida
      true -> :elixir
    end
  end

  defp seccion_del_dia(hoy) do
    case Date.day_of_week(hoy) do
      4 -> :sql
      d when d in [6, 7] -> :fin_de_semana
      _ -> :elixir
    end
  end

  defp primero([]), do: nil
  defp primero([{_seccion, texto} | _]), do: texto

  # Último fin de semana del mes: dentro de 7 días ya es otro mes.
  defp laboratorio?(hoy), do: fin_de_semana?(hoy) and Date.add(hoy, 7).month != hoy.month

  # --- Utilidades ---

  defp fin_de_semana?(dia), do: Date.day_of_week(dia) in [6, 7]

  defp leer(root, ruta) do
    case File.read(Path.join(root, ruta)) do
      {:ok, texto} -> String.split(texto, "\n")
      {:error, _} -> []
    end
  end
end

root = System.get_env("CLAUDE_PROJECT_DIR") || File.cwd!()

hoy =
  case System.get_env("TABLERO_HOY") do
    nil -> NaiveDateTime.local_now() |> NaiveDateTime.to_date()
    fecha -> Date.from_iso8601!(fecha)
  end

tablero =
  try do
    Tablero.armar(root, hoy)
  rescue
    error -> "tablero: no se pudo armar (#{Exception.message(error)})"
  end

%{
  "systemMessage" => tablero <> "\n→ /estudiar",
  "hookSpecificOutput" => %{
    "hookEventName" => "SessionStart",
    "additionalContext" => "Tablero de estudio del usuario (hook del garden):\n" <> tablero
  }
}
|> JSON.encode!()
|> IO.puts()
