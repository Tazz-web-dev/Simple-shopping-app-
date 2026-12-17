let storage = new LocalStorage();

/**
 * Home-screen service widget: shows today's featured product. Tapping it opens that product in the app.
 */
@Entry(storage)
@Component
struct WidgetCard {
  @LocalStorageProp('productId') productId: string = '1';
  @LocalStorageProp('productName') productName: string = 'Wireless Earbuds';
  @LocalStorageProp('price') price: string = '¥199';
  @LocalStorageProp('imageKey') imageKey: string = 'earbuds';

  @Builder ProductImage() {
    if (this.imageKey === 'shoes') {
      Image($r('app.media.product_shoes')).objectFit(ImageFit.Contain)
    } else if (this.imageKey === 'candle') {
      Image($r('app.media.product_candle')).objectFit(ImageFit.Contain)
    } else {
      Image($r('app.media.product_earbuds')).objectFit(ImageFit.Contain)
    }
  }

  build() {
    Column() {
      Text($r('app.string.widget_today_deal'))
        .fontSize(12)
        .fontColor('#FA2A2D')
        .fontWeight(FontWeight.Medium)
        .width('100%')
      Column() {
        this.ProductImage()
      }
      .layoutWeight(1)
      .width('100%')
      .padding({ top: 4, bottom: 4 })
      Text(this.productName)
        .fontSize(14)
        .fontColor('#182431')
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')
      Row() {
        Text(this.price).fontSize(16).fontWeight(FontWeight.Bold).fontColor('#FA2A2D')
        Blank()
        Text($r('app.string.widget_open')).fontSize(12).fontColor('#99182431')
      }
      .width('100%')
    }
    .width('100%')
    .height('100%')
    .padding(12)
    .linearGradient({ angle: 160, colors: [['#FFF1D6', 0], ['#FFFFFF', 1]] })
    .onClick(() => {
      postCardAction(this, {
        action: 'router',
        abilityName: 'EntryAbility',
        params: { productId: this.productId }
      });
    })
  }
}
