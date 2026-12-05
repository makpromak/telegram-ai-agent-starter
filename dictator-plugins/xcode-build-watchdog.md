# Xcode & Repo Build Watchdog (Custom Dictator Plugin)

## Purpose
Delegate targeted code fixes and test runs on local Mac repositories to the native **Claude Code** plugin, then return a concise mobile-friendly pass/fail report in Telegram.

## Workflow
1. Confirm target repository path and branch before modifying files.
2. Hand off implementation and test execution to the local **Claude Code** plugin (uses existing Claude subscription, zero extra API keys).
3. Summarize strictly:
   - Files modified (relative paths + line deltas)
   - Exact build / test command exit code and pass count
   - Any failing assertion or required manual decision

## Safety Rules
- Never run `git push`, `rm -rf`, database drops, or production deploys without an explicit **Ask** confirmation on the Mac.
