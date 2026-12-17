import Constants from '../common/constants/Constants';
import CourseModel from '../viewmodel/CourseModel';

@Component
export default struct CourseItem {
  @Prop itemStr: string = '';
  item?: CourseModel;
  onAddToCart: (item: CourseModel) => void = (item: CourseModel): void => {};
  onOpen: (item: CourseModel) => void = (item: CourseModel): void => {};

  aboutToAppear() {
    this.item = JSON.parse(this.itemStr) as CourseModel;
  }

  build() {
    Row() {
      Image(this.item !== undefined ? this.item?.imageUrl : '')
        .height(Constants.FULL_PERCENT)
        .aspectRatio(1)
      Column() {
        Text(this.item?.courseName)
          .fontSize($r('app.float.normal_font_size'))
          .fontColor($r('app.color.base_font_color'))
          .fontFamily($r('app.string.hei_ti_medium'))
          .maxLines(Constants.TITLE_LINE_NUMBER)
          .textOverflow({ overflow: TextOverflow.Clip })
          .lineHeight($r('app.float.title_line_height'))
          .width(Constants.FULL_PERCENT)
        Row() {
          Text(this.item?.price === 0 ? $r('app.string.free_price') : $r('app.string.price_str', this.item?.price))
            .fontSize($r('app.float.header_font_size'))
            .fontColor($r('app.color.price_color'))
            .fontFamily($r('app.string.hei_ti_medium'))
          Blank()
          Button(this.item !== undefined && this.item.stock === 0 ? $r('app.string.out_of_stock') :
            $r('app.string.add_to_cart'), { type: ButtonType.Capsule })
            .enabled(this.item !== undefined && this.item.stock > 0)
            .fontSize(12)
            .height(28)
            .padding({ left: 12, right: 12 })
            .backgroundColor($r('app.color.price_color'))
            .fontColor(Color.White)
            .onClick(() => {
              if (this.item !== undefined) {
                this.onAddToCart(this.item);
              }
            })
        }
        .width(Constants.FULL_PERCENT)
      }
      .padding($r('app.float.course_item_padding'))
      .layoutWeight(1)
      .alignItems(HorizontalAlign.Start)
      .justifyContent(FlexAlign.SpaceBetween)
      .height(Constants.FULL_PERCENT)
    }
    .clip(true)
    .borderRadius($r('app.float.normal_border_radius'))
    .backgroundColor($r('app.color.start_window_background'))
    .width('100%')
    .height($r('app.float.course_item_height'))
    .onClick(() => {
      if (this.item !== undefined) {
        this.onOpen(this.item);
      }
    })
  }
}
