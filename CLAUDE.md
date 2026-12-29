# CLAUDE.md — Digital Garden

## Idioma
Responde siempre en español.

## Estructura del proyecto

```
/
├── 00-inbox/          # Notas rápidas pendientes
├── 01-languages/
│   └── <lang>/
│       ├── core/      # Apuntes de fundamentos del lenguaje
│       ├── exercism/  # Ejercicios de Exercism (uno por carpeta)
│       └── progress.md
├── 02-concepts/       # Teoria agnóstica al lenguaje
├── 03-architecture/   # Patrones, diseño de sistemas
├── 04-devops/         # Docker, CI/CD, infraestructura
├── 05-projects/       # Snippets, PoCs
├── 06-resources/      # Bibliografía, templates, recursos
└── 07-tools/          # Herramientas agnósticas (Claude Code, etc.)
```

### Apuntes de Elixir

Los apuntes están en `01-languages/elixir/core/`. Explorar esa carpeta para encontrar el archivo relevante según el concepto a revisar.

## Sistema de estudio

El plan vive en `ROADMAP.md` (fases, semana tipo, recursos). La sesión diaria entra por `/estudiar`, que arma la sesión con `registro.md`, `repaso.md` y el inbox. Las capturas del trabajo llegan por `/capturar` y las lecciones de reviews por `/autopsia-pr` (skills globales, fuente en `07-tools/claude-code/skills/`). El tablero de `.claude/hooks/tablero.exs` se muestra al abrir la sesión.

**Repo público:** todo lo que se escribe aquí es genérico. Código, lógica de negocio, rutas, clientes o datos del trabajo van a `~/Dev/mono/notas/` (repo local privado).

## Convenciones de commits

Formato: `tipo: Description in English` (Conventional Commits; verbo en imperativo con mayúscula, sin punto final).

Tipos usados:
- `feat:` — solución de ejercicio o nueva funcionalidad
- `docs:` — apuntes, documentación
- `chore:` — tareas de mantenimiento

Ejemplos reales del proyecto:
- `feat: Add Elixir Exercism #16 exercise 'Name Badge' with initial files`
- `feat: Resolve Name Badge exercism #16`
- `docs: Add Charlists and Bitwise operators documentation to Elixir core fundamentals`

Siempre pedir confirmación antes de hacer un commit.

## Workflow: Exercism

### Comando: "nuevo ejercicio `<lenguaje>/<nombre>`"

1. Leer `01-languages/<lenguaje>/exercism/<nombre>/README.md`
2. Identificar los conceptos nuevos que introduce el ejercicio
3. Revisar los archivos de apuntes relevantes en `01-languages/<lenguaje>/` y determinar si ya están documentados o si hay que complementarlos
4. Explicar los conceptos nuevos al usuario (sin resolver el ejercicio)
5. Explicar el contexto narrativo del ejercicio: el escenario o historia que plantea (ej. "estás en un laboratorio y...", incluyendo convenciones o tablas relevantes)
6. Explicar qué pide el ejercicio, tarea por tarea
7. Hacer el commit inicial: `feat: Add <lenguaje> Exercism #N exercise '<Nombre>' with initial files`

### Comando: "finalizar ejercicio" (o "hacer commit")

1. Leer el archivo de solución actual
2. Verificar que compila y no tiene errores evidentes
3. Vincular apunte ↔ ejercicio: agregar el ejercicio a la sección `## 🏋️ Practicado en` de los apuntes cuyos conceptos se practicaron (crear la sección al final del apunte si no existe), con enlace relativo al README del ejercicio y una nota corta del concepto aplicado
4. Hacer el commit: `feat: Resolve <Nombre> exercism #N`

## Reglas para ejercicios de Exercism

- **Nunca dar la solución directamente.**
- Si el usuario pide revisión del progreso, señalar solo lo que falta o lo que puede mejorar, en forma de pistas o recomendaciones ("te recomiendo tener en cuenta...").
- Si el usuario pide explícitamente ver una solución alternativa (ej. "muéstrame cómo se haría con if"), se puede mostrar pero aclarando que es solo a modo ilustrativo.
