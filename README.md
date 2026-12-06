# Telegram AI Agent Starter Kit (Dictator + Serverless `tgcloud` + Security Blueprint)

Production-grade starter kit, macOS preflight verifier, MCP configurations, drop-in AI coding skill (`SKILL.md`), custom Dictator plugins, and a ready-to-deploy Telegram Serverless (`tgcloud`) bot + Mini App template.

Built to accompany the 3-part zero-hype engineering breakdown on **[@MakaryProAI](https://www.youtube.com/@MakaryProAI)** ([Full Telegram AI Series Playlist](https://www.youtube.com/playlist?list=PLGI7xGh3EMt4)):
- **Part 1 (`EN-YT-11`) — LIVE NOW:** [Telegram Dictator Full Guide: Install Traps, VM Architecture & Claude Code](https://youtu.be/InK64pPOjAo)
- **Part 2 (`EN-YT-12`) — PREMIERES DEC 6:** [Telegram's Secret AI Masterplan: $0 Serverless, Cocoon GPUs & 5 Bold 2027 Predictions](https://youtu.be/hA0UAv4uyLE)
- **Part 3 (`EN-YT-13`) — Coming Soon:** Power-User Playbook (All 33 Built-In Plugins, Loom Live UI Rewriting & Multi-Agent Missions)

---

## What Is Inside This Repo

| Path | What It Does |
|---|---|
| [`scripts/dictator-preflight.sh`](scripts/dictator-preflight.sh) | Executable macOS preflight check that catches the **2 real install traps** BEFORE you launch Dictator: detects Mac App Store Telegram (`_MASReceipt`, which fails pairing), checks Telegram `>= 13.2.0`, checks Apple Silicon + macOS `14+`, and verifies `>= 10 GB` free disk (`8.59 GB` hard VM floor). |
| [`mcp-configs/`](mcp-configs/) | Copy-paste `dictator mcp` configurations for **Claude Code**, **Claude Desktop**, **Cursor**, and **Google Antigravity** (signed `SetupScope` stdio server). |
| [`skills/telegram-dictator-architect/SKILL.md`](skills/telegram-dictator-architect/SKILL.md) | Drop-in agent skill (`SKILL.md`) teaching Claude Code, Cursor, or Antigravity how to audit Dictator, author safe Markdown plugins, and build valid `tgcloud/` V8-sandboxed Serverless bots without tripping runtime limits. |
| [`tgcloud-starter/`](tgcloud-starter/) | Clean, compliant Telegram Serverless (`tgcloud`) bot + Mini App backend template (`AGENTS.md`, `tgcloud.jsonc`, `schema.js`, `handlers/message.js`, `endpoints/items.js`) following official `core.telegram.org/bots/serverless` constraints. |
| [`dictator-plugins/`](dictator-plugins/) | Two real custom Markdown plugins for Dictator (`daily-ai-radar.md`, `xcode-build-watchdog.md`) with strict read/ask safety boundaries. |
| [`security/hardening-checklist.md`](security/hardening-checklist.md) | Production threat model: `Allow / Ask / Never` permissions matrix, group-chat prompt-injection defense, Keychain host proxy audit, and `@BotFather` Remote Bot owner lockdown. |

---

## 60-Second Quickstart (macOS Apple Silicon)

### 1. Run the Preflight Checker (Catches Both Real Traps)
```bash
chmod +x scripts/dictator-preflight.sh
./scripts/dictator-preflight.sh
```

### 2. Wire `dictator mcp` Into Claude Code (1 Command)
```bash
claude mcp add dictator /Applications/Dictator.app/Contents/Helpers/dictator mcp
```
Then open Claude Code (or Claude Desktop / Cursor / Antigravity with [`mcp-configs/antigravity-cursor-mcp.json`](mcp-configs/antigravity-cursor-mcp.json)) and say:
> `"Run dictator doctor, verify my Debian 13 VM setup, and list only the macOS permission clicks I need to approve."`

### 3. Install the Agent Skill (Claude Code / Cursor / Antigravity)
```bash
mkdir -p ~/.claude/skills/telegram-dictator-architect
cp skills/telegram-dictator-architect/SKILL.md ~/.claude/skills/telegram-dictator-architect/SKILL.md
```

### 4. Scaffold Telegram Serverless (`tgcloud`) Locally While on the Waitlist
```bash
npm create @tgcloud/bot my-bot
# Or copy our pre-wired template from ./tgcloud-starter/
```

---

## Official Primary Sources
- **Dictator Official Download:** https://macos.telegram.org/dictator/
- **Dictator Open-Source Repo:** https://github.com/TelegramMessenger/Dictator
- **Telegram for macOS Direct (`13.2.0+`):** https://telegram.org/dl/macos
- **Telegram Serverless Official Spec:** https://core.telegram.org/bots/serverless
- **Cocoon Confidential Compute Network:** https://cocoon.org/gpu-owners

---

## License
MIT. Use freely in personal and commercial projects. Star the repo if the preflight script saved you from the Mac App Store trap!
