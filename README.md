# agent-skills

Personal skills library for [Claude Code](https://claude.ai/code).

## Skills

| Skill | Description |
|-------|-------------|
| [integrate-skill](skills/integrate-skill/SKILL.md) | Loads all skills from this repo into `~/.claude/skills/` |
| [postman-to-openapi](skills/postman-to-openapi/SKILL.md) | Converts/syncs a Postman collection export into an OpenAPI YAML spec |

## Quick Start

```bash
git clone git@github.com:Alonza0314/agent-skills.git ~/agent-skills
```

Open Claude Code inside the cloned directory. The `integrate-skill` is automatically available as a project-level skill. Run:

```
/integrate-skill
/reload-skills
```

### Updating skills later

```bash
git -C ~/agent-skills pull
```

Then `/integrate-skill` and `/reload-skills` in Claude Code.

## Adding a New Skill

Create a new directory under `skills/` with a `SKILL.md` file:

```
skills/
  my-new-skill/
    SKILL.md          # Required: name + description frontmatter
    supporting-file   # Optional: scripts, references, examples
```

Minimal `SKILL.md`:

```markdown
---
name: my-new-skill
description: Use when [specific triggering conditions]
---

# My New Skill

...
```

## Structure

```
agent-skills/
  skills/
    integrate-skill/   # Loads this repo's skills to local
  .claude-plugin/
    plugin.json        # Plugin metadata
  README.md
```
