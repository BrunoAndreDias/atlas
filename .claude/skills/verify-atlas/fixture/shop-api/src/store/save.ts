import Database from 'better-sqlite3'
export function save(order: unknown) { new Database('shop.sqlite').prepare('insert').run(order) }
