import { OrderModel, OrderLine } from '../viewmodel/OrderModel';

/**
 * Order history.
 */
@Component
export default struct OrderList {
  @Prop orders: OrderModel[] = [];

  build() {
    Column() {
      if (this.orders.length === 0) {
        Text($r('app.string.no_orders'))
          .fontSize(16)
          .fontColor($r('app.color.normal_font_color'))
          .width('100%')
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
      } else {
        Scroll() {
          Column({ space: 12 }) {
            ForEach(this.orders, (order: OrderModel) => {
              Column({ space: 6 }) {
                Row() {
                  Text(`#${order.orderId}`).fontSize(14).fontWeight(FontWeight.Medium)
                    .fontColor($r('app.color.base_font_color'))
                  Blank()
                  Text(order.time).fontSize(12).fontColor($r('app.color.normal_font_color'))
                }
                .width('100%')
                ForEach(order.lines, (line: OrderLine) => {
                  Row() {
                    Text(`${line.name}  x${line.quantity}`).fontSize(14)
                      .fontColor($r('app.color.base_font_color')).layoutWeight(1)
                    Text($r('app.string.price_str', line.price * line.quantity)).fontSize(14)
                      .fontColor($r('app.color.base_font_color'))
                  }
                  .width('100%')
                }, (line: OrderLine) => `${order.orderId}_${line.name}`)
                Row() {
                  Text($r('app.string.shipping')).fontSize(13).fontColor($r('app.color.normal_font_color'))
                  Blank()
                  Text(order.shipping === 0 ? $r('app.string.free_price') : $r('app.string.price_str', order.shipping))
                    .fontSize(13).fontColor($r('app.color.normal_font_color'))
                }
                .width('100%')
                Row() {
                  Text($r('app.string.total')).fontSize(15).fontColor($r('app.color.base_font_color'))
                  Blank()
                  Text($r('app.string.price_str', order.total)).fontSize(16).fontWeight(FontWeight.Bold)
                    .fontColor($r('app.color.price_color'))
                }
                .width('100%')
                Text(order.addressText).fontSize(12).fontColor($r('app.color.normal_font_color')).width('100%')
              }
              .padding(14)
              .borderRadius(14)
              .backgroundColor($r('app.color.start_window_background'))
            }, (order: OrderModel) => order.orderId)
          }
          .padding({ left: 16, right: 16, bottom: 16 })
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off)
      }
    }
    .width('100%')
    .height('100%')
  }
}
