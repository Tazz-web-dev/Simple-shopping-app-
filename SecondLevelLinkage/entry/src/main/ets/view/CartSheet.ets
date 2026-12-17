import Constants from '../common/constants/Constants';
import AddressModel from '../viewmodel/AddressModel';
import CartItem from '../viewmodel/CartItem';
import AddressManager from './AddressManager';

/**
 * Cart + checkout panel shown in a bottom sheet.
 * step 'cart'     : review items, change quantities.
 * step 'checkout' : choose delivery address, see shipping and total, place the order.
 * step 'address'  : pick / add / edit delivery addresses.
 */
@Component
export default struct CartSheet {
  @Prop cartItems: CartItem[] = [];
  @Prop addresses: AddressModel[] = [];
  @Prop selectedAddressId: string = '';
  @Prop step: string = 'cart';
  onStepChange: (step: string) => void = (step: string): void => {};
  onChangeQty: (productId: number, delta: number) => void = (productId: number, delta: number): void => {};
  onSaveAddress: (address: AddressModel) => void = (address: AddressModel): void => {};
  onDeleteAddress: (id: string) => void = (id: string): void => {};
  onSelectAddress: (id: string) => void = (id: string): void => {};
  onPlaceOrder: () => void = (): void => {};

  getSubtotal(): number {
    let total: number = 0;
    this.cartItems.forEach((item: CartItem) => {
      total += item.price * item.quantity;
    });
    return total;
  }

  getShipping(): number {
    const subtotal: number = this.getSubtotal();
    return subtotal === 0 || subtotal >= Constants.FREE_SHIPPING_THRESHOLD ? 0 : Constants.SHIPPING_FEE;
  }

  getSelectedAddress(): AddressModel | undefined {
    return this.addresses.find((a: AddressModel) => a.id === this.selectedAddressId);
  }

  getTitle(): Resource {
    if (this.step === 'checkout') {
      return $r('app.string.checkout');
    }
    if (this.step === 'address') {
      return $r('app.string.delivery_address');
    }
    return $r('app.string.cart');
  }

  @Builder SummaryRow(label: Resource, value: Resource, highlight: boolean) {
    Row() {
      Text(label).fontSize(highlight ? 16 : 14).fontColor($r('app.color.base_font_color'))
      Blank()
      Text(value)
        .fontSize(highlight ? 20 : 14)
        .fontWeight(highlight ? FontWeight.Bold : FontWeight.Normal)
        .fontColor(highlight ? $r('app.color.price_color') : $r('app.color.base_font_color'))
    }
    .width('100%')
  }

  build() {
    Column() {
      Row() {
        if (this.step !== 'cart') {
          Button($r('app.string.back'), { type: ButtonType.Normal })
            .fontSize(14)
            .fontColor($r('app.color.base_font_color'))
            .backgroundColor(Color.Transparent)
            .onClick(() => {
              this.onStepChange(this.step === 'address' ? 'checkout' : 'cart');
            })
        }
        Text(this.getTitle())
          .fontSize(20)
          .fontWeight(FontWeight.Medium)
          .fontColor($r('app.color.base_font_color'))
          .layoutWeight(1)
          .textAlign(this.step === 'cart' ? TextAlign.Start : TextAlign.Center)
        if (this.step !== 'cart') {
          Blank().width(60)
        }
      }
      .width('100%')
      .height(56)
      .padding({ left: 16, right: 16 })

      if (this.step === 'address') {
        AddressManager({
          addresses: this.addresses,
          selectedId: this.selectedAddressId,
          onSave: (address: AddressModel): void => this.onSaveAddress(address),
          onDelete: (id: string): void => this.onDeleteAddress(id),
          onSelect: (id: string): void => {
            this.onSelectAddress(id);
            this.onStepChange('checkout');
          }
        })
        .layoutWeight(1)
      } else {
        if (this.cartItems.length === 0) {
          Text($r('app.string.empty_cart'))
            .fontSize(16)
            .fontColor($r('app.color.normal_font_color'))
            .width('100%')
            .layoutWeight(1)
            .textAlign(TextAlign.Center)
        } else {
          Scroll() {
            Column({ space: 12 }) {
              if (this.step === 'checkout') {
                // delivery address card
                Column({ space: 6 }) {
                  Text($r('app.string.delivery_address')).fontSize(14).fontColor($r('app.color.normal_font_color'))
                    .width('100%')
                  if (this.getSelectedAddress() !== undefined) {
                    Text(`${this.getSelectedAddress()?.name}  ${this.getSelectedAddress()?.phone}`)
                      .fontSize(16).fontWeight(FontWeight.Medium).fontColor($r('app.color.base_font_color'))
                      .width('100%')
                    Text(this.getSelectedAddress()?.detail)
                      .fontSize(14).fontColor($r('app.color.base_font_color')).width('100%')
                    Text($r('app.string.change')).fontSize(14).fontColor($r('app.color.price_color')).width('100%')
                  } else {
                    Text($r('app.string.add_address')).fontSize(16).fontColor($r('app.color.price_color'))
                      .width('100%')
                  }
                }
                .padding(14)
                .borderRadius(14)
                .backgroundColor($r('app.color.base_background'))
                .onClick(() => this.onStepChange('address'))
              }

              ForEach(this.cartItems, (item: CartItem) => {
                Row({ space: 12 }) {
                  Image(item.imageUrl).width(64).height(64).borderRadius(12)
                  Column({ space: 6 }) {
                    Text(item.name)
                      .fontSize(14)
                      .fontColor($r('app.color.base_font_color'))
                      .maxLines(2)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                      .width('100%')
                    Text($r('app.string.price_str', item.price))
                      .fontSize(14)
                      .fontColor($r('app.color.price_color'))
                  }
                  .layoutWeight(1)
                  .alignItems(HorizontalAlign.Start)

                  if (this.step === 'cart') {
                    Row({ space: 8 }) {
                      Button('-', { type: ButtonType.Circle })
                        .width(28).height(28).fontSize(16)
                        .backgroundColor($r('app.color.base_background'))
                        .fontColor($r('app.color.base_font_color'))
                        .onClick(() => this.onChangeQty(item.productId, -1))
                      Text(`${item.quantity}`).fontSize(14).width(24).textAlign(TextAlign.Center)
                      Button('+', { type: ButtonType.Circle })
                        .width(28).height(28).fontSize(16)
                        .backgroundColor($r('app.color.base_background'))
                        .fontColor($r('app.color.base_font_color'))
                        .enabled(item.quantity < item.stock)
                        .onClick(() => this.onChangeQty(item.productId, 1))
                    }
                  } else {
                    Text(`x${item.quantity}`).fontSize(14).fontColor($r('app.color.base_font_color'))
                  }
                }
                .width('100%')
              }, (item: CartItem) => `${item.productId}_${item.quantity}_${this.step}`)

              if (this.step === 'checkout') {
                Text($r('app.string.payment_note')).fontSize(13).fontColor($r('app.color.normal_font_color'))
                  .width('100%')
              }
            }
            .padding({ left: 16, right: 16 })
          }
          .layoutWeight(1)
          .scrollBar(BarState.Off)
        }

        Column({ space: 8 }) {
          this.SummaryRow($r('app.string.subtotal'), $r('app.string.price_str', this.getSubtotal()), false)
          this.SummaryRow($r('app.string.shipping'),
            this.getShipping() === 0 ? $r('app.string.free_price') : $r('app.string.price_str', this.getShipping()),
            false)
          if (this.getShipping() > 0) {
            Text($r('app.string.free_ship_hint', Constants.FREE_SHIPPING_THRESHOLD - this.getSubtotal()))
              .fontSize(12).fontColor($r('app.color.normal_font_color')).width('100%')
          }
          this.SummaryRow($r('app.string.total'), $r('app.string.price_str', this.getSubtotal() + this.getShipping()),
            true)

          if (this.step === 'cart') {
            Button($r('app.string.checkout'), { type: ButtonType.Capsule })
              .width('100%')
              .height(44)
              .backgroundColor($r('app.color.price_color'))
              .enabled(this.cartItems.length > 0)
              .onClick(() => this.onStepChange('checkout'))
          } else {
            Button($r('app.string.place_order'), { type: ButtonType.Capsule })
              .width('100%')
              .height(44)
              .backgroundColor($r('app.color.price_color'))
              .enabled(this.cartItems.length > 0 && this.getSelectedAddress() !== undefined)
              .onClick(() => this.onPlaceOrder())
          }
        }
        .padding(16)
      }
    }
    .width('100%')
    .height('100%')
  }
}
