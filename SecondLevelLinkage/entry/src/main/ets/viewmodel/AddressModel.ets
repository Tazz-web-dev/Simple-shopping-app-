/**
 * A saved delivery address.
 */
export default class AddressModel {
  id: string;
  name: string;
  phone: string;
  detail: string;
  isDefault: boolean;

  constructor(id: string, name: string, phone: string, detail: string, isDefault: boolean) {
    this.id = id;
    this.name = name;
    this.phone = phone;
    this.detail = detail;
    this.isDefault = isDefault;
  }
}
