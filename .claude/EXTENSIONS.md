# Claude Code extensions in this repo

Setup after cloning: `bash scripts/setup-claude-extensions.sh` (idempotent; log in `.claude/setup.log`).

## Installed

| Source | What | How | License / pinned commit |
|---|---|---|---|
| miron-tech/wholesaler-claude-skills | `property-recon`, `comp-analyzer`, `creative-finance`, `deal-stacker`, `rehab-estimator`, `conversation-coach`, `wholesale-start-here` | Copied into `.claude/skills/`. `start-here` was renamed `wholesale-start-here`. Its `_system/` files moved under that skill. The TX county configs are in `property-recon/county-configs/` | MIT @ 6470e84 |
| sasha-deneux/claude-skills-cre | `ai-deal-screener`, `ai-underwriting-copilot`, `rent-roll-normalizer`, `developer-feasibility`, `zoning-entitlement-decoder`, `entitlement-permit-monitor`, `due-diligence-checklist`, `lp-reporting`, `off-market-deal-sourcing`, `real-estate-skill-pack` | Copied into `.claude/skills/` | MIT @ 0b10514 |
| AmazingPhotoVideo/ai-for-realtors | `listing-presentation`, `seller-persona-strategist`, `objection-handler`, `discovery-bot`, `lead-magnet-generator`, `ai-voice-agent`, `listing-photo-enhancer` | **The repo has no license**, so these skills are not committed to this public repo. The setup script fetches them at the pinned commit into gitignored folders | No license @ 0662da3 |
| zellerhaus/batchdata-mcp-real-estate | MCP server `batchdata`: verify, autocomplete and geocode addresses; look up, search and count properties | Source in `tools/mcp/batchdata/`, built by the setup script, registered in `.mcp.json`. **Needs `BATCHDATA_API_KEY`** (paid BatchData account). Without the key, the server exits at startup | MIT @ 5a57876 |
| affaan-m/everything-claude-code | Marketplace `ecc` | Registered in `.claude/settings.json` but **not enabled**. To enable: `/plugin install ecc@ecc` | MIT |
| garrytan/gstack | Marketplace `gstack` | Registered but **not enabled**. To enable: `/plugin install gstack@gstack` | MIT |

Every copied or fetched skill file was scanned for hidden Unicode, shell pipes, credential paths and exfiltration endpoints. Nothing turned up.

## Not installed (and why)

| Source | Reason |
|---|---|
| ccedacero/nyc-property-intel | Uses NYC public data only. It has no Sioux Falls / Minnehaha / Lincoln County coverage |
| listflow-studio/listflow-ai | A Streamlit + Gemini web app, not a Claude extension. Claude skills already cover the same copy work |
| KhadimHussain12/AI-Powered-Mortgage-Rate-Optimizer | A WordPress plugin that *simulates* rates on the client side. Showing made-up rates on a licensee site is a compliance risk |
| doorbis/.github | An organization profile README. There is nothing to install |
| hesreallyhim/awesome-claude-code | A curated list, not an installable package |
| gsd-build/get-shit-done | Its `npx` installer writes to `~/.claude`. Run it on your own machine if you want it |
| davila7/claude-code-templates | An `npx claude-code-templates` CLI. Use it as needed instead of copying 900+ components |
