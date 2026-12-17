/**
 * One line of a placed order.
 */
export class OrderLine {
  name: string;
  quantity: number;
  price: number;

  constructor(name: string, quantity: number, price: number) {
    this.name = name;
    this.quantity = quantity;
    this.price = price;
  }
}

/**
 * A placed order (saved on the device).
 */
export class OrderModel {
  orderId: string;
  time: string;
  lines: OrderLine[];
  shipping: number;
  total: number;
  addressText: string;

  constructor(orderId: string, time: string, lines: OrderLine[], shipping: number, total: number,
    addressText: string) {
    this.orderId = orderId;
    this.time = time;
    this.lines = lines;
    this.shipping = shipping;
    this.total = total;
    this.addressText = addressText;
  }
}
