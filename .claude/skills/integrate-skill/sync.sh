#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_SKILLS_DIR="$(cd "${SCRIPT_DIR}/../../.." && pwd)/skills"
SKILLS_DIR="${HOME}/.claude/skills"

echo "Syncing skills from ${REPO_SKILLS_DIR} to ${SKILLS_DIR}..."
mkdir -p "${SKILLS_DIR}"

count=0
for skill_dir in "${REPO_SKILLS_DIR}"/*/; do
    [ -d "${skill_dir}" ] || continue
    skill_name=$(basename "${skill_dir}")
    cp -r "${skill_dir}" "${SKILLS_DIR}/"
    echo "  Loaded: ${skill_name}"
    count=$((count + 1))
done

echo ""
echo "Done. ${count} skill(s) synced to ${SKILLS_DIR}"
echo "Run /reload-skills in Claude Code to activate them."
