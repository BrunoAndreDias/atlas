import { save } from '../store/save'
import { charge } from '../pay/charge'
export function routes(app: any) { app.post('/api/orders', (order: unknown) => { charge(order); save(order) }) }
