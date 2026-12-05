# AGENTS.md — Telegram Serverless (`tgcloud`) Coding Guide

This project runs on **Telegram Serverless (`tgcloud`)**, an isolated V8 JavaScript runtime co-located with Telegram's Bot API.

## Mandatory Runtime Rules
1. **Zero arbitrary `npm` packages, zero WebAssembly, zero filesystem (`fs`) access.** Write clean standard ES Modules.
2. **Always include explicit `.js` extensions** on relative imports (`import { formatRow } from '../lib/format.js';`).
3. **Database (`tgcloud/schema.js`):**
   - Uses built-in SQLite with Drizzle-style schema declarations.
   - **NO SQL foreign keys.** Store parent IDs as plain indexed integers/strings.
   - Every database query is asynchronous — always `await`.
4. **Module Responsibilities:**
   - `tgcloud/handlers/` — Telegram update handlers (`message.js`, `callback_query.js`).
   - `tgcloud/endpoints/` — Functions exposed to the hosted Mini App (`https://app<app_id>.tgcloud.ai/`) via `Telegram.WebApp.Serverless.call`.
   - `tgcloud/lib/` — Pure shared helper logic.
5. **Two-Step Deploy Workflow:**
   - Test locally: `npx tgcloud run`
   - Deploy code: `npx tgcloud push`
   - Apply DB changes: `npx tgcloud migrate`
