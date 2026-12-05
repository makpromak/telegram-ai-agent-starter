import { db, eq, desc } from 'tgcloud/db';
import { savedItems } from '../schema.js';
import { formatItemsList } from '../lib/format.js';

export default async function onMessage(ctx) {
  const text = (ctx.message?.text || '').trim();
  const userId = ctx.from?.id;
  if (!userId || !text) return;

  if (text === '/start') {
    await ctx.reply(
      'Welcome to Telegram Serverless Starter!\n' +
      '• `/save <idea>` — store an item in built-in SQLite\n' +
      '• `/list` — view your latest saved items'
    );
    return;
  }

  if (text.startsWith('/save ')) {
    const title = text.slice(6).trim().slice(0, 240);
    if (!title) {
      await ctx.reply('Usage: `/save Build my first tgcloud Mini App`');
      return;
    }
    await db.insert(savedItems).values({
      userId,
      title,
      category: 'idea',
      createdAt: Date.now(),
    });
    await ctx.reply(`Saved to SQLite: "${title}"`);
    return;
  }

  if (text === '/list') {
    const rows = await db
      .select()
      .from(savedItems)
      .where(eq(savedItems.userId, userId))
      .orderBy(desc(savedItems.id))
      .limit(10);
    await ctx.reply(formatItemsList(rows));
  }
}
