# 🔁 Cola de repaso

Repetición espaciada con cajas (sistema Leitner). `/estudiar` toma las preguntas vencidas en el calentamiento y en el modo día malo.

- **Formato:** `- [cN · AAAA-MM-DD] pregunta — fuente`
  - `cN`: caja 1–5.
  - `AAAA-MM-DD`: próxima fecha de repaso.
  - `fuente`: enlace relativo al apunte o patrón de donde salió.
- **Acierto:** sube una caja; la fecha nueva es hoy + el intervalo de la caja nueva.
- **Fallo:** vuelve a `c1` con fecha de mañana.
- **Intervalos:** c1 = 1 día · c2 = 3 días · c3 = 7 días · c4 = 14 días · c5 = 30 días.
- **Acierto en c5:** la pregunta pasa a "Dominadas" con formato `- [dominada · AAAA-MM-DD] pregunta — fuente`.
- Se responde con tus palabras, sin mirar notas.

## Pendientes

## Dominadas
