import CourseModel from '../viewmodel/CourseModel';

/**
 * Full-screen product page: big picture, description, specs, quantity, add to cart / buy now.
 */
@Component
export default struct ProductDetail {
  @Prop product: CourseModel = new CourseModel(0, 0, '', $r('app.media.icon'), 0, '', [], 0, 0, 0);
  @State quantity: number = 1;
  topPadding: number = 0;
  onClose: () => void = (): void => {};
  onAdd: (quantity: number) => void = (quantity: number): void => {};
  onBuyNow: (quantity: number) => void = (quantity: number): void => {};

  aboutToAppear() {
    this.quantity = 1;
  }

  build() {
    Column() {
      Row() {
        Button('‹', { type: ButtonType.Circle })
          .width(40).height(40).fontSize(24)
          .fontColor($r('app.color.base_font_color'))
          .backgroundColor($r('app.color.base_background'))
          .onClick(() => this.onClose())
        Text($r('app.string.product_details'))
          .fontSize(18)
          .fontWeight(FontWeight.Medium)
          .fontColor($r('app.color.base_font_color'))
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
        Blank().width(40)
      }
      .width('100%')
      .padding({ left: 12, right: 12, top: this.topPadding + 8, bottom: 8 })

      Scroll() {
        Column({ space: 12 }) {
          Image(this.product.imageUrl)
            .width('100%')
            .aspectRatio(1.4)
            .objectFit(ImageFit.Contain)
            .backgroundColor($r('app.color.start_window_background'))
            .borderRadius(20)
          Row() {
            Text($r('app.string.price_str', this.product.price))
              .fontSize(28)
              .fontWeight(FontWeight.Bold)
              .fontColor($r('app.color.price_color'))
            Blank()
            Text(this.product.stock > 0 ? $r('app.string.in_stock', this.product.stock) :
              $r('app.string.out_of_stock'))
              .fontSize(14)
              .fontColor(this.product.stock > 0 ? $r('app.color.base_font_color') : $r('app.color.price_color'))
          }
          .width('100%')
          Text(this.product.courseName)
            .fontSize(22)
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.base_font_color'))
            .width('100%')
          Text($r('app.string.rating_text', this.product.rating.toFixed(1), this.product.reviews))
            .fontSize(14)
            .fontColor($r('app.color.normal_font_color'))
            .width('100%')

          Text($r('app.string.description'))
            .fontSize(16).fontWeight(FontWeight.Medium).width('100%').margin({ top: 8 })
            .fontColor($r('app.color.base_font_color'))
          Text(this.product.description.length > 0 ? this.product.description : $r('app.string.no_description'))
            .fontSize(14).lineHeight(22).width('100%')
            .fontColor($r('app.color.base_font_color'))

          Text($r('app.string.specifications'))
            .fontSize(16).fontWeight(FontWeight.Medium).width('100%').margin({ top: 8 })
            .fontColor($r('app.color.base_font_color'))
          Column() {
            ForEach(this.product.specs, (spec: string) => {
              Text(spec)
                .fontSize(14)
                .fontColor($r('app.color.base_font_color'))
                .width('100%')
                .padding({ top: 10, bottom: 10 })
                .border({ width: { bottom: 1 }, color: $r('app.color.base_background') })
            }, (spec: string) => spec)
          }
          .width('100%')
          .padding({ left: 14, right: 14 })
          .backgroundColor($r('app.color.start_window_background'))
          .borderRadius(14)

          Row() {
            Text($r('app.string.quantity')).fontSize(16).fontColor($r('app.color.base_font_color'))
            Blank()
            Button('-', { type: ButtonType.Circle })
              .width(32).height(32).fontSize(18)
              .backgroundColor($r('app.color.base_background'))
              .fontColor($r('app.color.base_font_color'))
              .enabled(this.quantity > 1)
              .onClick(() => {
                this.quantity = this.quantity - 1;
              })
            Text(`${this.quantity}`).fontSize(16).width(40).textAlign(TextAlign.Center)
            Button('+', { type: ButtonType.Circle })
              .width(32).height(32).fontSize(18)
              .backgroundColor($r('app.color.base_background'))
              .fontColor($r('app.color.base_font_color'))
              .enabled(this.quantity < this.product.stock)
              .onClick(() => {
                this.quantity = this.quantity + 1;
              })
          }
          .width('100%')
          .margin({ top: 8, bottom: 16 })
        }
        .padding({ left: 16, right: 16 })
      }
      .layoutWeight(1)
      .scrollable(ScrollDirection.Vertical)
      .scrollBar(BarState.Off)

      Row({ space: 12 }) {
        Button($r('app.string.add_to_cart'), { type: ButtonType.Capsule })
          .layoutWeight(1).height(46)
          .fontColor($r('app.color.price_color'))
          .backgroundColor($r('app.color.base_background'))
          .enabled(this.product.stock > 0)
          .onClick(() => this.onAdd(this.quantity))
        Button($r('app.string.buy_now'), { type: ButtonType.Capsule })
          .layoutWeight(1).height(46)
          .backgroundColor($r('app.color.price_color'))
          .enabled(this.product.stock > 0)
          .onClick(() => this.onBuyNow(this.quantity))
      }
      .width('100%')
      .padding(16)
      .backgroundColor($r('app.color.start_window_background'))
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.base_background'))
  }
}
