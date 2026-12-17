/**
 * An entry in the shopping cart.
 */
export default class CartItem {
  productId: number;
  name: string;
  imageUrl: Resource;
  price: number;
  quantity: number;
  stock: number;

  constructor(productId: number, name: string, imageUrl: Resource, price: number, quantity: number, stock: number) {
    this.productId = productId;
    this.name = name;
    this.imageUrl = imageUrl;
    this.price = price;
    this.quantity = quantity;
    this.stock = stock;
  }
}
