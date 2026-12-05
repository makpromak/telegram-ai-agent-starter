export function formatItemsList(rows) {
  if (!rows || rows.length === 0) {
    return 'Your inbox is empty. Send `/save <note>` to store your first item.';
  }
  return rows
    .map((r, idx) => `${idx + 1}. [${r.category}] ${r.title}`)
    .join('\n');
}
