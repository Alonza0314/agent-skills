---
name: integrate-skill
description: Use when you want to load all skills from this repository into ~/.claude/skills/ so they are available in all future Claude Code sessions
---

# Integrate Skill

## Overview

Copies all skills from this repository's `skills/` directory into `~/.claude/skills/`, making them available globally in all future Claude Code sessions.

## Steps

Run the sync script:

```bash
bash .claude/skills/integrate-skill/sync.sh
```

Then reload skills in Claude Code:

```
/reload-skills
```

## Updating Later

After pulling new skills from the repo:

```bash
git pull
```

Then invoke this skill again to re-sync.
