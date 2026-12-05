// Drizzle-style SQLite schema for Telegram Serverless (no foreign keys)
import { sqliteTable, integer, text } from 'tgcloud/db';

export const savedItems = sqliteTable('saved_items', {
  id: integer('id').primaryKey({ autoIncrement: true }),
  userId: integer('user_id').notNull(),
  title: text('title').notNull(),
  category: text('category').notNull().default('inbox'),
  createdAt: integer('created_at').notNull(),
});
