import { promptAction } from '@kit.ArkUI';
import AddressModel from '../viewmodel/AddressModel';

/**
 * Address book: list, add, edit, delete. Tapping an address selects it.
 */
@Component
export default struct AddressManager {
  @Prop addresses: AddressModel[] = [];
  @Prop selectedId: string = '';
  @State editing: boolean = false;
  @State editId: string = '';
  @State fName: string = '';
  @State fPhone: string = '';
  @State fDetail: string = '';
  @State fDefault: boolean = false;
  onSave: (address: AddressModel) => void = (address: AddressModel): void => {};
  onDelete: (id: string) => void = (id: string): void => {};
  onSelect: (id: string) => void = (id: string): void => {};

  startEdit(address?: AddressModel): void {
    if (address !== undefined) {
      this.editId = address.id;
      this.fName = address.name;
      this.fPhone = address.phone;
      this.fDetail = address.detail;
      this.fDefault = address.isDefault;
    } else {
      this.editId = '';
      this.fName = '';
      this.fPhone = '';
      this.fDetail = '';
      this.fDefault = this.addresses.length === 0;
    }
    this.editing = true;
  }

  save(): void {
    if (this.fName.trim().length === 0 || this.fPhone.trim().length < 6 || this.fDetail.trim().length === 0) {
      promptAction.showToast({ message: $r('app.string.fill_all') });
      return;
    }
    const id: string = this.editId.length > 0 ? this.editId : `${Date.now()}`;
    this.onSave(new AddressModel(id, this.fName.trim(), this.fPhone.trim(), this.fDetail.trim(), this.fDefault));
    this.editing = false;
  }

  build() {
    Column() {
      if (this.editing) {
        Scroll() {
          Column({ space: 12 }) {
            Text(this.editId.length > 0 ? $r('app.string.edit_address') : $r('app.string.new_address'))
              .fontSize(18).fontWeight(FontWeight.Medium).width('100%')
              .fontColor($r('app.color.base_font_color'))
            TextInput({ placeholder: $r('app.string.receiver_name'), text: this.fName })
              .onChange((value: string) => {
                this.fName = value;
              })
            TextInput({ placeholder: $r('app.string.phone'), text: this.fPhone })
              .type(InputType.PhoneNumber)
              .onChange((value: string) => {
                this.fPhone = value;
              })
            TextArea({ placeholder: $r('app.string.address_detail'), text: this.fDetail })
              .height(90)
              .onChange((value: string) => {
                this.fDetail = value;
              })
            Row() {
              Text($r('app.string.set_default')).fontSize(14).fontColor($r('app.color.base_font_color'))
              Blank()
              Toggle({ type: ToggleType.Switch, isOn: this.fDefault })
                .onChange((isOn: boolean) => {
                  this.fDefault = isOn;
                })
            }
            .width('100%')
            Row({ space: 12 }) {
              Button($r('app.string.cancel'), { type: ButtonType.Capsule })
                .layoutWeight(1).height(44)
                .fontColor($r('app.color.base_font_color'))
                .backgroundColor($r('app.color.base_background'))
                .onClick(() => {
                  this.editing = false;
                })
              Button($r('app.string.save'), { type: ButtonType.Capsule })
                .layoutWeight(1).height(44)
                .backgroundColor($r('app.color.price_color'))
                .onClick(() => this.save())
            }
            .width('100%')
            .margin({ top: 8 })
          }
          .padding({ left: 16, right: 16, top: 8 })
        }
        .layoutWeight(1)
        .scrollBar(BarState.Off)
      } else {
        if (this.addresses.length === 0) {
          Text($r('app.string.no_address'))
            .fontSize(16)
            .fontColor($r('app.color.normal_font_color'))
            .width('100%')
            .layoutWeight(1)
            .textAlign(TextAlign.Center)
        } else {
          Scroll() {
            Column({ space: 12 }) {
              ForEach(this.addresses, (address: AddressModel) => {
                Column({ space: 6 }) {
                  Row({ space: 8 }) {
                    Text(address.name).fontSize(16).fontWeight(FontWeight.Medium)
                      .fontColor($r('app.color.base_font_color'))
                    Text(address.phone).fontSize(14).fontColor($r('app.color.normal_font_color'))
                    if (address.isDefault) {
                      Text($r('app.string.default_tag'))
                        .fontSize(11).fontColor(Color.White)
                        .backgroundColor($r('app.color.price_color'))
                        .borderRadius(8).padding({ left: 6, right: 6, top: 2, bottom: 2 })
                    }
                    Blank()
                    if (address.id === this.selectedId) {
                      Text('✓').fontSize(18).fontColor($r('app.color.price_color'))
                    }
                  }
                  .width('100%')
                  Text(address.detail).fontSize(14).fontColor($r('app.color.base_font_color')).width('100%')
                  Row({ space: 16 }) {
                    Text($r('app.string.edit')).fontSize(14).fontColor($r('app.color.price_color'))
                      .onClick(() => this.startEdit(address))
                    Text($r('app.string.delete')).fontSize(14).fontColor($r('app.color.normal_font_color'))
                      .onClick(() => this.onDelete(address.id))
                  }
                  .width('100%')
                  .margin({ top: 4 })
                }
                .padding(14)
                .borderRadius(14)
                .backgroundColor($r('app.color.start_window_background'))
                .border({
                  width: 2,
                  color: address.id === this.selectedId ? $r('app.color.price_color') : Color.Transparent
                })
                .onClick(() => this.onSelect(address.id))
              }, (address: AddressModel) => `${address.id}_${address.name}_${address.phone}_${address.detail}_${address.isDefault}_${this.selectedId}`)
            }
            .padding({ left: 16, right: 16 })
          }
          .layoutWeight(1)
          .scrollBar(BarState.Off)
        }
        Button($r('app.string.add_address'), { type: ButtonType.Capsule })
          .width('90%').height(46)
          .backgroundColor($r('app.color.price_color'))
          .margin({ top: 12, bottom: 16 })
          .onClick(() => this.startEdit())
      }
    }
    .width('100%')
    .height('100%')
  }
}
