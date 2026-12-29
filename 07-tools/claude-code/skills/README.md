# Skills globales de Claude Code

Código fuente de las skills que uso desde cualquier repo (trabajo, worktrees, otros proyectos). Viven aquí para tener historial en git y se enlazan con un [symlink](../../../02-concepts/symlinks.md) a `~/.claude/skills/`, que es donde Claude Code busca las skills globales.

| Skill | Para qué | Dónde se usa |
|---|---|---|
| [`capturar`](capturar/SKILL.md) | Guardar algo que no entiendo para estudiarlo después | En el trabajo, en cualquier repo |
| [`autopsia-pr`](autopsia-pr/SKILL.md) | Aprender de los comentarios de un review | En el trabajo, al atender un review |

La skill diaria `/estudiar` no está aquí: es una skill del garden (`.claude/skills/estudiar/`), porque solo tiene sentido dentro de este repo.

## Instalar (una vez por máquina)

```bash
ln -s ~/Dev/personal/digital_garden/07-tools/claude-code/skills/capturar ~/.claude/skills/capturar
ln -s ~/Dev/personal/digital_garden/07-tools/claude-code/skills/autopsia-pr ~/.claude/skills/autopsia-pr
```

Verificar con `ls -l ~/.claude/skills/`: cada enlace apunta a esta carpeta. Los cambios se hacen aquí y se ven en todos los repos sin copiar nada. Claude Code carga las skills al iniciar la sesión, así que un cambio se nota en la siguiente sesión.
