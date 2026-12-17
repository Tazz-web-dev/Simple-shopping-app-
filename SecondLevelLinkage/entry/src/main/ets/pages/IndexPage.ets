import { promptAction } from '@kit.ArkUI';
import { common } from '@kit.AbilityKit';
import Constants from '../common/constants/Constants';
import ShopStorage from '../common/ShopStorage';
import ClassifyModel from '../viewmodel/ClassifyModel';
import CourseModel from '../viewmodel/CourseModel';
import CartItem from '../viewmodel/CartItem';
import AddressModel from '../viewmodel/AddressModel';
import { OrderModel, OrderLine } from '../viewmodel/OrderModel';
import CourseItem from '../view/CourseItem';
import ClassifyItem from '../view/ClassityItem';
import CartSheet from '../view/CartSheet';
import ProductDetail from '../view/ProductDetail';
import AddressManager from '../view/AddressManager';
import OrderList from '../view/OrderList';
import ClassifyViewModel from '../viewmodel/ClassifyViewModel';

const KEY_ADDRESSES: string = 'addresses';
const KEY_SELECTED: string = 'selectedAddress';
const KEY_ORDERS: string = 'orders';

@Entry
@Component
struct IndexPage {
  @StorageLink('statusBarHeight') statusBarHeight: number = 0;
  @StorageLink('bottomHeight') bottomHeight: number = 0;
  @StorageLink('openProductId') @Watch('onOpenRequest') openProductId: string = '';
  @State currentClassify: number = 0; // selected classify index.
  @State requestSuccess: boolean = false; // is loading data.
  @State classifyList: Array<ClassifyModel> = []; // what is shown (after search).
  @State query: string = '';
  @State cartItems: CartItem[] = [];
  @State addresses: AddressModel[] = [];
  @State selectedAddressId: string = '';
  @State orders: OrderModel[] = [];
  @State showSheet: boolean = false;
  @State sheetMode: string = 'cart'; // 'cart' | 'addresses' | 'orders'
  @State cartStep: string = 'cart'; // 'cart' | 'checkout' | 'address'
  @State showDetail: boolean = false;
  @State detailProduct: CourseModel =
    new CourseModel(0, 0, '', $r('app.media.icon'), 0, '', [], 0, 0, 0);
  private allList: Array<ClassifyModel> = [];
  private context?: common.UIAbilityContext;
  private classifyScroller: Scroller = new Scroller();
  private scroller: Scroller = new Scroller();

  aboutToAppear() {
    this.context = this.getUIContext().getHostContext() as common.UIAbilityContext;
    this.loadSavedData();
    setTimeout(() => {
      this.allList = ClassifyViewModel.getLinkData();
      this.classifyList = this.allList;
      this.requestSuccess = true;
      this.onOpenRequest();
    }, Constants.LOADING_DURATION);
  }

  // The home-screen widget asked us to show a product.
  onOpenRequest(): void {
    if (this.openProductId === '' || this.allList.length === 0) {
      return;
    }
    const id: number = Number(this.openProductId);
    this.allList.forEach((c: ClassifyModel) => {
      c.courseList.forEach((p: CourseModel) => {
        if (p.courseId === id) {
          this.openDetail(p);
        }
      });
    });
    this.openProductId = '';
  }

  async loadSavedData(): Promise<void> {
    if (this.context === undefined) {
      return;
    }
    const addressJson: string = await ShopStorage.load(this.context, KEY_ADDRESSES, '[]');
    const orderJson: string = await ShopStorage.load(this.context, KEY_ORDERS, '[]');
    const selected: string = await ShopStorage.load(this.context, KEY_SELECTED, '');
    this.addresses = JSON.parse(addressJson) as AddressModel[];
    this.orders = JSON.parse(orderJson) as OrderModel[];
    this.selectedAddressId = selected;
    this.ensureSelectedAddress();
  }

  persist(key: string, value: string): void {
    if (this.context !== undefined) {
      ShopStorage.save(this.context, key, value);
    }
  }

  // ---------- search ----------
  applyFilter(): void {
    const q: string = this.query.trim().toLowerCase();
    if (q.length === 0) {
      this.classifyList = this.allList;
    } else {
      const result: ClassifyModel[] = [];
      this.allList.forEach((c: ClassifyModel) => {
        const matches: CourseModel[] = c.courseList.filter((p: CourseModel) =>
        p.courseName.toLowerCase().includes(q));
        if (matches.length > 0) {
          result.push(new ClassifyModel(c.classifyId, c.classifyName, matches));
        }
      });
      this.classifyList = result;
    }
    this.currentClassify = 0;
  }

  // ---------- cart ----------
  getCartCount(): number {
    let count: number = 0;
    this.cartItems.forEach((item: CartItem) => {
      count += item.quantity;
    });
    return count;
  }

  getSubtotal(): number {
    let total: number = 0;
    this.cartItems.forEach((item: CartItem) => {
      total += item.price * item.quantity;
    });
    return total;
  }

  addToCart(product: CourseModel, quantity: number, silent: boolean): void {
    const next: CartItem[] = this.cartItems.slice();
    const index: number = next.findIndex((c: CartItem) => c.productId === product.courseId);
    const currentQty: number = index >= 0 ? next[index].quantity : 0;
    const newQty: number = Math.min(currentQty + quantity, product.stock);
    if (newQty <= currentQty) {
      promptAction.showToast({ message: $r('app.string.max_stock', product.stock), duration: 1500 });
      return;
    }
    const item: CartItem =
      new CartItem(product.courseId, product.courseName, product.imageUrl, product.price, newQty, product.stock);
    if (index >= 0) {
      next[index] = item;
    } else {
      next.push(item);
    }
    this.cartItems = next;
    if (!silent) {
      promptAction.showToast({ message: $r('app.string.added_to_cart'), duration: 1000 });
    }
  }

  changeQuantity(productId: number, delta: number): void {
    const next: CartItem[] = [];
    this.cartItems.forEach((c: CartItem) => {
      if (c.productId === productId) {
        const qty: number = Math.min(c.quantity + delta, c.stock);
        if (qty > 0) {
          next.push(new CartItem(c.productId, c.name, c.imageUrl, c.price, qty, c.stock));
        }
      } else {
        next.push(c);
      }
    });
    this.cartItems = next;
  }

  // ---------- product detail ----------
  openDetail(product: CourseModel): void {
    // use the original catalog entry, so every field (description, specs ...) is there
    let full: CourseModel = product;
    this.allList.forEach((c: ClassifyModel) => {
      c.courseList.forEach((p: CourseModel) => {
        if (p.courseId === product.courseId) {
          full = p;
        }
      });
    });
    this.detailProduct = full;
    this.showDetail = true;
  }

  buyNow(quantity: number): void {
    this.addToCart(this.detailProduct, quantity, true);
    this.showDetail = false;
    setTimeout(() => {
      this.sheetMode = 'cart';
      this.cartStep = 'checkout';
      this.showSheet = true;
    }, 400);
  }

  // ---------- addresses ----------
  ensureSelectedAddress(): void {
    const exists: boolean = this.addresses.some((a: AddressModel) => a.id === this.selectedAddressId);
    if (!exists) {
      const def: AddressModel | undefined = this.addresses.find((a: AddressModel) => a.isDefault);
      this.selectedAddressId = def !== undefined ? def.id : (this.addresses.length > 0 ? this.addresses[0].id : '');
    }
  }

  saveAddress(address: AddressModel): void {
    let next: AddressModel[] = [];
    let found: boolean = false;
    this.addresses.forEach((a: AddressModel) => {
      if (a.id === address.id) {
        next.push(address);
        found = true;
      } else {
        next.push(a);
      }
    });
    if (!found) {
      next.push(address);
    }
    if (address.isDefault || next.length === 1) {
      next = next.map((a: AddressModel) => new AddressModel(a.id, a.name, a.phone, a.detail, a.id === address.id));
      this.selectedAddressId = address.id;
    }
    this.addresses = next;
    this.ensureSelectedAddress();
    this.persist(KEY_ADDRESSES, JSON.stringify(this.addresses));
    this.persist(KEY_SELECTED, this.selectedAddressId);
  }

  deleteAddress(id: string): void {
    this.addresses = this.addresses.filter((a: AddressModel) => a.id !== id);
    this.ensureSelectedAddress();
    this.persist(KEY_ADDRESSES, JSON.stringify(this.addresses));
    this.persist(KEY_SELECTED, this.selectedAddressId);
  }

  selectAddress(id: string): void {
    this.selectedAddressId = id;
    this.persist(KEY_SELECTED, id);
  }

  // ---------- orders ----------
  formatTime(): string {
    const d: Date = new Date();
    const pad = (n: number): string => n < 10 ? `0${n}` : `${n}`;
    return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())} ${pad(d.getHours())}:${pad(d.getMinutes())}`;
  }

  placeOrder(): void {
    const address: AddressModel | undefined = this.addresses.find((a: AddressModel) => a.id === this.selectedAddressId);
    if (address === undefined || this.cartItems.length === 0) {
      promptAction.showToast({ message: $r('app.string.no_address') });
      return;
    }
    const subtotal: number = this.getSubtotal();
    const shipping: number = subtotal >= Constants.FREE_SHIPPING_THRESHOLD ? 0 : Constants.SHIPPING_FEE;
    const lines: OrderLine[] = this.cartItems.map((c: CartItem) => new OrderLine(c.name, c.quantity, c.price));
    const order: OrderModel = new OrderModel(`${Date.now()}`, this.formatTime(), lines, shipping, subtotal + shipping,
      `${address.name} ${address.phone}, ${address.detail}`);
    // TODO: send `order` to your own server / payment service here.
    this.orders = [order].concat(this.orders);
    this.persist(KEY_ORDERS, JSON.stringify(this.orders));
    this.cartItems = [];
    this.cartStep = 'cart';
    this.showSheet = false;
    promptAction.showToast({ message: $r('app.string.order_placed'), duration: 2500 });
  }

  openSheet(mode: string): void {
    this.sheetMode = mode;
    this.cartStep = 'cart';
    this.showSheet = true;
  }

  // ---------- UI ----------
  @Builder ClassifyHeader(classifyName: ResourceStr) {
    Row() {
      Text(classifyName)
        .fontSize($r('app.float.header_font_size'))
        .fontColor($r('app.color.base_font_color'))
        .fontFamily($r('app.string.hei_ti_medium'))
        .fontWeight(Constants.TITLE_FONT_WEIGHT)
    }
    .padding({ left: $r('app.float.item_padding_left') })
    .height($r('app.float.classify_item_height'))
    .width(Constants.FULL_PERCENT)
    .backgroundColor($r('app.color.base_background'))
  }

  @Builder SheetBuilder() {
    if (this.sheetMode === 'cart') {
      CartSheet({
        cartItems: this.cartItems,
        addresses: this.addresses,
        selectedAddressId: this.selectedAddressId,
        step: this.cartStep,
        onStepChange: (step: string): void => {
          this.cartStep = step;
        },
        onChangeQty: (productId: number, delta: number): void => this.changeQuantity(productId, delta),
        onSaveAddress: (address: AddressModel): void => this.saveAddress(address),
        onDeleteAddress: (id: string): void => this.deleteAddress(id),
        onSelectAddress: (id: string): void => this.selectAddress(id),
        onPlaceOrder: (): void => this.placeOrder()
      })
    } else if (this.sheetMode === 'addresses') {
      Column() {
        Text($r('app.string.my_addresses'))
          .fontSize(20).fontWeight(FontWeight.Medium).fontColor($r('app.color.base_font_color'))
          .width('100%').height(56).padding({ left: 16 })
        AddressManager({
          addresses: this.addresses,
          selectedId: this.selectedAddressId,
          onSave: (address: AddressModel): void => this.saveAddress(address),
          onDelete: (id: string): void => this.deleteAddress(id),
          onSelect: (id: string): void => this.selectAddress(id)
        })
        .layoutWeight(1)
      }
      .width('100%')
      .height('100%')
    } else {
      Column() {
        Text($r('app.string.my_orders'))
          .fontSize(20).fontWeight(FontWeight.Medium).fontColor($r('app.color.base_font_color'))
          .width('100%').height(56).padding({ left: 16 })
        OrderList({ orders: this.orders })
          .layoutWeight(1)
      }
      .width('100%')
      .height('100%')
    }
  }

  @Builder DetailBuilder() {
    ProductDetail({
      product: this.detailProduct,
      topPadding: this.statusBarHeight,
      onClose: (): void => {
        this.showDetail = false;
      },
      onAdd: (quantity: number): void => {
        this.addToCart(this.detailProduct, quantity, false);
      },
      onBuyNow: (quantity: number): void => this.buyNow(quantity)
    })
  }

  classifyChangeAction(index: number, isClassify: boolean): void {
    if (this.currentClassify !== index) {
      // change the classify status.
      this.currentClassify = index;
      if (isClassify) {
        // scroll the product list.
        this.scroller.scrollToIndex(index);
      } else {
        // scroll the category list.
        this.classifyScroller.scrollToIndex(index);
      }
    }
  }

  build() {
    Column() {
      // top bar: search + orders + addresses
      if (this.requestSuccess) {
        Row({ space: 8 }) {
          Search({ value: this.query, placeholder: $r('app.string.search_hint') })
            .layoutWeight(1)
            .height(40)
            .onChange((value: string) => {
              this.query = value;
              this.applyFilter();
            })
          Button($r('app.string.orders'), { type: ButtonType.Capsule })
            .height(36).fontSize(13)
            .fontColor($r('app.color.base_font_color'))
            .backgroundColor($r('app.color.start_window_background'))
            .onClick(() => this.openSheet('orders'))
          Button($r('app.string.addresses'), { type: ButtonType.Capsule })
            .height(36).fontSize(13)
            .fontColor($r('app.color.base_font_color'))
            .backgroundColor($r('app.color.start_window_background'))
            .onClick(() => this.openSheet('addresses'))
        }
        .width(Constants.FULL_PERCENT)
        .padding({ left: 8, right: 8, top: 8, bottom: 8 })
      }

      Row() {
        if (this.requestSuccess) {
          if (this.classifyList.length === 0) {
            Text($r('app.string.no_results'))
              .fontColor($r('app.color.normal_font_color'))
              .textAlign(TextAlign.Center)
              .height(Constants.FULL_PERCENT)
              .width(Constants.FULL_PERCENT)
          } else {
            List({ scroller: this.classifyScroller }) {
              ForEach(this.classifyList, (item: ClassifyModel, index?: number) => {
                ListItem() {
                  ClassifyItem({
                    classifyName: item.classifyName,
                    isSelected: this.currentClassify === index,
                    onClickAction: () => {
                      if (index !== undefined) {
                        this.classifyChangeAction(index, true);
                      }
                    }
                  })
                }
              }, (item: ClassifyModel) => item.classifyName.toString() + this.currentClassify)
            }
            .height(Constants.FULL_PERCENT)
            .width($r('app.float.classify_item_width'))
            .backgroundColor($r('app.color.classify_background'))
            .scrollBar(BarState.Off)

            List({ scroller: this.scroller }) {
              ForEach(this.classifyList, (classifyItem: ClassifyModel) => {
                ListItemGroup({
                  header: this.ClassifyHeader(classifyItem.classifyName),
                  space: Constants.COURSE_ITEM_PADDING
                }) {
                  ForEach(classifyItem.courseList, (courseItem: CourseModel) => {
                    ListItem() {
                      CourseItem({
                        itemStr: JSON.stringify(courseItem),
                        onAddToCart: (product: CourseModel): void => this.addToCart(product, 1, false),
                        onOpen: (product: CourseModel): void => this.openDetail(product)
                      })
                    }
                  }, (courseItem: CourseModel) => `${courseItem.courseId}`)
                }
              }, (item: ClassifyModel) => `${item.classifyId}_${this.query}`)
            }
            .height(Constants.FULL_PERCENT)
            .width(Constants.FULL_PERCENT)
            .padding({ left: $r('app.float.item_padding_left'), right: $r('app.float.course_item_padding') })
            .sticky(StickyStyle.Header)
            .layoutWeight(1)
            .edgeEffect(EdgeEffect.None)
            .onScrollIndex((start: number) => this.classifyChangeAction(start, false))
          }
        } else {
          Text($r('app.string.loading'))
            .fontFamily($r('app.string.hei_ti_medium'))
            .textAlign(TextAlign.Center)
            .height(Constants.FULL_PERCENT)
            .width(Constants.FULL_PERCENT)
        }
      }
      .layoutWeight(1)
      .width(Constants.FULL_PERCENT)

      if (this.requestSuccess) {
        // cart bar
        Row() {
          Text($r('app.string.items_count', this.getCartCount()))
            .fontSize(14)
            .fontColor($r('app.color.base_font_color'))
          Text($r('app.string.price_str', this.getSubtotal()))
            .fontSize(18)
            .fontWeight(FontWeight.Bold)
            .fontColor($r('app.color.price_color'))
            .margin({ left: 12 })
          Blank()
          Button($r('app.string.view_cart'), { type: ButtonType.Capsule })
            .height(36)
            .fontSize(14)
            .backgroundColor($r('app.color.price_color'))
            .onClick(() => this.openSheet('cart'))
        }
        .width(Constants.FULL_PERCENT)
        .height(60)
        .padding({ left: 16, right: 16 })
        .backgroundColor($r('app.color.start_window_background'))
      }
    }
    .padding({
      top: this.statusBarHeight,
      bottom: this.bottomHeight
    })
    .backgroundColor($r('app.color.base_background'))
    .height(Constants.FULL_PERCENT)
    .width(Constants.FULL_PERCENT)
    .bindSheet($$this.showSheet, this.SheetBuilder(), {
      height: SheetSize.LARGE,
      showClose: true,
      backgroundColor: $r('app.color.start_window_background'),
      onDisappear: () => {
        this.cartStep = 'cart';
      }
    })
    .bindContentCover($$this.showDetail, this.DetailBuilder(), { modalTransition: ModalTransition.DEFAULT })
  }
}
