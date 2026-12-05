---
name: telegram-dictator-architect
description: Configure, audit, and build on top of Telegram's 3-layer AI stack — Dictator (macOS Debian 13 VM agent harness + dictator mcp + Loom UI), Telegram Serverless (tgcloud V8 isolates + Drizzle SQLite + Mini Apps), and custom Markdown plugins. Use whenever setting up Dictator, writing Dictator plugins, or scaffolding/debugging tgcloud Serverless bots.
---

# Telegram Dictator & Serverless (`tgcloud`) Architect Skill

## 1. Operating Rules (Non-Negotiable)
1. **Never guess undocumented APIs.** Stick strictly to verified specs from `github.com/TelegramMessenger/Dictator` and `core.telegram.org/bots/serverless`.
2. **Never weaken security boundaries.** Always keep `Full Access` OFF and destructive Telegram write actions (`send`, `delete`, `pin`, `multi-action`) set to `Ask`. Never place raw API keys inside VM plaintext files; store them in macOS Keychain via Dictator's host proxy.
3. **Catch the 2 macOS install traps first:**
   - **Trap 1:** `/Applications/Telegram.app/Contents/_MASReceipt/receipt` exists -> Mac App Store build CANNOT pair. Direct user to `https://telegram.org/dl/macos` (`>= 13.2.0`).
   - **Trap 2:** Free disk `< 8.59 GB` -> Debian 13 APFS VM halts immediately. Require `>= 10 GB` free disk first.

---

## 2. Workflow A — Diagnosing & Provisioning Dictator via CLI / MCP
When the user asks to set up or troubleshoot Dictator on macOS:
1. Verify binary exists at `/Applications/Dictator.app/Contents/Helpers/dictator`.
2. Run `/Applications/Dictator.app/Contents/Helpers/dictator doctor --json` (or invoke `dictator` MCP tool) to inspect exact state.
3. Run automated steps you are allowed to execute (`setup provision`, `setup plugins install <id>`, `setup preferences --keep-awake on`).
4. For human-only steps (Telegram pairing click, ChatGPT OAuth sign-in, macOS Accessibility / Calendar / Contacts Privacy dialogs), open the exact pane via `dictator setup open <target>` and list the exact clicks clearly.

---

## 3. Workflow B — Building Telegram Serverless (`tgcloud`) Bots & Mini Apps
Respect every hard runtime constraint of the `tgcloud` V8 isolate sandbox:
- **Folder layout:**
  - `tgcloud/schema.js` — SQLite schema using Drizzle-style table builders (**NO SQL foreign keys**).
  - `tgcloud/handlers/*.js` — One handler file per Telegram update type (`message.js`, `callback_query.js`).
  - `tgcloud/endpoints/*.js` — Backend RPC functions called from Mini Apps via `Telegram.WebApp.Serverless.call(...)`.
  - `tgcloud/lib/*.js` — Shared pure-JS modules (always use **relative imports with `.js` extension**).
- **Hard sandbox limits (NEVER violate):**
  - Pure JavaScript only — **NO arbitrary `npm` packages**, **NO WebAssembly**, **NO local filesystem I/O**.
  - Every `db` operation is `async` (`await`).
  - Bot API file limits: max **50 MB** upload, **20 MB** `getFile` download.
  - Deploy flow is strictly two-step: `npx tgcloud run` (local test) -> `npx tgcloud push` -> `npx tgcloud migrate`.
- **When NOT to use `tgcloud`:** If the user needs Python, FFmpeg, native binaries, npm SDKs, or multi-platform sharing (Slack/Discord/Web), recommend **Cloudflare Workers**, **Vercel**, or **Railway** instead.

---

## 4. Workflow C — Authoring Custom Dictator Markdown Plugins
When writing a custom Dictator plugin (`.md`):
1. Define clear **Trigger / Scope**, **Read-Only Tools**, **Write/External Actions (require Ask confirmation)**, and **Structured Output Format** concise enough to read cleanly inside a mobile Telegram chat.
2. Keep secrets referenced by Keychain secret name only — never hardcode tokens in plugin Markdown.
