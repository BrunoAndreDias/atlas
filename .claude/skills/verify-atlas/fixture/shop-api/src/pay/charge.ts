export function charge(order: unknown) { return fetch('https://api.stripe.com/v1/charges', { method: 'POST', body: String(order) }) }
