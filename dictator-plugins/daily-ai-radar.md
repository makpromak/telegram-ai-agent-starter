# Daily AI Engineering Radar (Custom Dictator Plugin)

## Purpose
Compile a 60-second morning briefing of high-signal AI engineering releases, GitHub repos, and unread work mentions, delivered cleanly to your pinned Telegram AI Assistant chat.

## Allowed Actions (Read-Only)
- Read unread messages from user-approved **Work** and **Engineering** folders only (never secret chats).
- Check Hacker News / GitHub trending releases via built-in `hackernews` and `github` plugins.
- Query Hindsight Deep Memory for the user's active projects to filter out irrelevant noise.

## Restricted Actions (Always Ask Before Executing)
- Never reply to any external chat, post to Slack/X, or open GitHub issues without explicit user approval.

## Output Format (Mobile-First)
1. **Top 3 Actionable Signals** (1 sentence + primary link each)
2. **Urgent Mentions Requiring Your Reply** (chat name + 1-line summary)
3. **Suggested Next Action** (1 concrete question user can answer with "yes" or "skip")
