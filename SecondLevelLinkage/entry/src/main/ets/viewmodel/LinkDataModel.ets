/**
 * One product row of the catalog (see ClassifyViewModel.ets).
 */
export default class LinkDataModel {
  superId: number;
  superName: ResourceStr;
  id: number;
  courseName: string;
  imageUrl: Resource;
  price: number;
  description: string;
  specs: string[];
  rating: number;
  reviews: number;
  stock: number;

  constructor(superId: number, superName: ResourceStr, id: number, courseName: string, imageUrl: Resource,
    price: number, description: string, specs: string[], rating: number, reviews: number, stock: number) {
    this.superId = superId;
    this.superName = superName;
    this.id = id;
    this.courseName = courseName;
    this.imageUrl = imageUrl;
    this.price = price;
    this.description = description;
    this.specs = specs;
    this.rating = rating;
    this.reviews = reviews;
    this.stock = stock;
  }
}
