import { cart } from '../cart/cart'
import { send } from '../checkout/send'
export function page() { return send(cart()) }
