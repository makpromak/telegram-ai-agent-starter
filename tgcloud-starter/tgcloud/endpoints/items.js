// Callable securely from your hosted Mini App via:
//   await Telegram.WebApp.Serverless.call('items', { limit: 20 })
import { db, eq, desc } from 'tgcloud/db';
import { savedItems } from '../schema.js';

export default async function getItems(req) {
  const userId = req.user?.id;
  if (!userId) {
    return { ok: false, error: 'Unauthorized Mini App session' };
  }
  const limit = Math.min(50, Math.max(1, Number(req.body?.limit || 20)));
  const rows = await db
    .select()
    .from(savedItems)
    .where(eq(savedItems.userId, userId))
    .orderBy(desc(savedItems.id))
    .limit(limit);
  return { ok: true, count: rows.length, items: rows };
}
