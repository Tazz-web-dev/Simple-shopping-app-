/**
 * Product model (named CourseModel for historical reasons).
 */
export default class CourseModel {
  classifyId: number;
  courseId: number;
  courseName: string;
  imageUrl: Resource;
  price: number;
  description: string;
  specs: string[];
  rating: number;
  reviews: number;
  stock: number;

  constructor(classifyId: number, courseId: number, courseName: string, imageUrl: Resource, price: number,
    description: string, specs: string[], rating: number, reviews: number, stock: number) {
    this.classifyId = classifyId;
    this.courseId = courseId;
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
