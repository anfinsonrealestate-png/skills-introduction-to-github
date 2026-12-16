# Claude Code extensions in this repo

Setup after cloning: `bash scripts/setup-claude-extensions.sh` (idempotent; log in `.claude/setup.log`).

## Installed

| Source | What | How | License / pinned commit |
|---|---|---|---|
| sasha-deneux/claude-skills-cre | `ai-deal-screener`, `ai-underwriting-copilot`, `rent-roll-normalizer`, `developer-feasibility`, `zoning-entitlement-decoder`, `entitlement-permit-monitor`, `due-diligence-checklist`, `lp-reporting`, `off-market-deal-sourcing`, `real-estate-skill-pack` | Copied into `.claude/skills/` | MIT @ 0b10514 |
| AmazingPhotoVideo/ai-for-realtors | `listing-presentation`, `seller-persona-strategist`, `objection-handler`, `discovery-bot`, `lead-magnet-generator`, `ai-voice-agent`, `listing-photo-enhancer` | **The repo has no license**, so these skills are not committed to this public repo. The setup script fetches them at the pinned commit into gitignored folders | No license @ 0662da3 |
| affaan-m/everything-claude-code | Marketplace `ecc` | Registered in `.claude/settings.json` but **not enabled**. To enable: `/plugin install ecc@ecc` | MIT |
| garrytan/gstack | Marketplace `gstack` | Registered but **not enabled**. To enable: `/plugin install gstack@gstack` | MIT |

Every copied or fetched skill file was scanned for hidden Unicode, shell pipes, credential paths and exfiltration endpoints. Nothing turned up.

## Not installed (and why)

| Source | Reason |
|---|---|
| miron-tech/wholesaler-claude-skills | Removed 2026-12-16 by owner decision. Built for Texas wholesaling and scores sellers on distress signals (probate/death), a South Dakota license-law and agency-disclosure risk for a licensed broker associate |
| zellerhaus/batchdata-mcp-real-estate | Removed 2026-12-16 by owner decision. A paid BatchData account that duplicates RPR and RealAI property data |
| ccedacero/nyc-property-intel | Uses NYC public data only. It has no Sioux Falls / Minnehaha / Lincoln County coverage |
| listflow-studio/listflow-ai | A Streamlit + Gemini web app, not a Claude extension. Claude skills already cover the same copy work |
| KhadimHussain12/AI-Powered-Mortgage-Rate-Optimizer | A WordPress plugin that *simulates* rates on the client side. Showing made-up rates on a licensee site is a compliance risk |
| doorbis/.github | An organization profile README. There is nothing to install |
| hesreallyhim/awesome-claude-code | A curated list, not an installable package |
| gsd-build/get-shit-done | Its `npx` installer writes to `~/.claude`. Run it on your own machine if you want it |
| davila7/claude-code-templates | An `npx claude-code-templates` CLI. Use it as needed instead of copying 900+ components |
