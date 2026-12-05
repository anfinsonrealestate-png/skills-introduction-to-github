#!/usr/bin/env bash
# Idempotent setup for this repo's Claude Code extensions.
# Run once after cloning: bash scripts/setup-claude-extensions.sh
# Output goes to .claude/setup.log.
set -uo pipefail
ROOT="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/.." && pwd)}"
LOG="$ROOT/.claude/setup.log"
exec >>"$LOG" 2>&1
echo "== $(date -u +%FT%TZ) setup start"

# 1) BatchData MCP server: install deps + compile once.
MCP="$ROOT/tools/mcp/batchdata"
if [ ! -f "$MCP/batchdata_mcp_server.js" ] || [ "$MCP/batchdata_mcp_server.ts" -nt "$MCP/batchdata_mcp_server.js" ]; then
  (cd "$MCP" && npm ci --no-audit --no-fund --silent \
    && npx --no-install tsc batchdata_mcp_server.ts --target ES2022 --module NodeNext --moduleResolution NodeNext --skipLibCheck) \
    && echo "batchdata: built" || echo "batchdata: BUILD FAILED"
fi

# 2) AmazingPhotoVideo/ai-for-realtors skills. That repo has no license, so it is fetched
#    at a pinned, reviewed commit instead of being committed to this public repo.
PIN=0662da38bda961770bc663e75aabc0667f8d9140
SKILLS="listing-presentation lead-magnet-generator seller-persona-strategist ai-voice-agent listing-photo-enhancer objection-handler discovery-bot"
if [ ! -f "$ROOT/.claude/skills/discovery-bot/SKILL.md" ]; then
  TMP=$(mktemp -d)
  if git -C "$TMP" init -q && git -C "$TMP" fetch -q --depth 1 https://github.com/AmazingPhotoVideo/ai-for-realtors.git "$PIN" \
     && git -C "$TMP" checkout -q FETCH_HEAD; then
    for s in $SKILLS; do mkdir -p "$ROOT/.claude/skills/$s"; cp "$TMP/skills/$s/SKILL.md" "$ROOT/.claude/skills/$s/SKILL.md"; done
    f="$ROOT/.claude/skills/listing-photo-enhancer/SKILL.md"   # upstream file lacks frontmatter
    head -1 "$f" | grep -q '^---' || sed -i '1i ---\nname: listing-photo-enhancer\ndescription: AI-assisted listing photo enhancement prompts, edit briefs, QA checklists and MLS-safe disclosure language that never misrepresents the property.\n---\n' "$f"
    echo "ai-for-realtors: installed @ $PIN"
  else echo "ai-for-realtors: FETCH FAILED"; fi
  rm -rf "$TMP"
fi
echo "== setup done"
