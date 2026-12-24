import { price } from '../cart/price'
export function send(items: number[]) { return fetch('/api/orders', { method: 'POST', body: JSON.stringify([price(1), ...items]) }) }
