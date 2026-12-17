import ClassifyModel from './ClassifyModel';
import CourseModel from './CourseModel';
import LinkDataModel from './LinkDataModel';

class ClassifyViewModel {
  /**
   * Group the catalog into categories.
   */
  getLinkData(): Array<ClassifyModel> {
    let linkDataList: Array<ClassifyModel> = [];
    let superId: number = 0;
    LINK_DATA.forEach((item: LinkDataModel) => {
      if (superId !== item.superId) {
        linkDataList.push(new ClassifyModel(item.superId, item.superName, []));
      }
      linkDataList[linkDataList.length - 1].courseList.push(new CourseModel(item.superId, item.id, item.courseName,
        item.imageUrl, item.price, item.description, item.specs, item.rating, item.reviews, item.stock));
      superId = item.superId;
    });
    return linkDataList;
  }
}

let classifyViewModel = new ClassifyViewModel();

export default classifyViewModel as ClassifyViewModel;

/**
 * PRODUCT CATALOG - edit this list to change what the app sells.
 * new LinkDataModel(categoryId, categoryName, productId, name, image, price,
 *                   description, specs, rating, reviewCount, stock)
 *  - keep the same categoryId/categoryName for products of one category, and keep categories together.
 *  - productId must be unique across the whole list.
 *  - image: copy your photo into entry/src/main/resources/base/media/ (e.g. my_shoes.jpg)
 *    and reference it as $r('app.media.my_shoes') (file name without extension).
 *    Square photos (e.g. 800 x 800) look best.
 *  - stock 0 shows "Out of stock" and disables buying.
 */
const LINK_DATA: LinkDataModel[] = [
  new LinkDataModel(1, 'Electronics', 1, 'Wireless Earbuds', $r('app.media.product_earbuds'), 199,
    'True wireless earbuds with active noise cancelling and a pocket-size charging case. Clear calls and all-day comfort.',
    ['Battery: 8 h + 24 h with case', 'Bluetooth: 5.3', 'Water resistance: IPX4', 'Colour: White'],
    4.6, 1284, 42),
  new LinkDataModel(1, 'Electronics', 2, 'Smart Watch', $r('app.media.product_smartwatch'), 399,
    'AMOLED smart watch that tracks heart rate, sleep and workouts, and shows your phone notifications on your wrist.',
    ['Display: 1.4 in AMOLED', 'Battery: up to 10 days', 'Water resistance: 5 ATM', 'Sensors: heart rate, SpO2, GPS'],
    4.5, 862, 15),
  new LinkDataModel(1, 'Electronics', 3, 'Bluetooth Speaker', $r('app.media.product_speaker'), 129,
    'Portable speaker with deep bass and 360° sound. Splash-proof, so it comes along to the beach or the garden.',
    ['Output: 20 W', 'Battery: 12 h', 'Bluetooth: 5.2', 'Water resistance: IPX6'],
    4.4, 640, 30),
  new LinkDataModel(1, 'Electronics', 4, 'Power Bank', $r('app.media.product_powerbank'), 79,
    'Slim 10,000 mAh power bank with fast charging and a digital level display. Charges two devices at once.',
    ['Capacity: 10,000 mAh', 'Output: 22.5 W fast charge', 'Ports: USB-C, USB-A', 'Weight: 210 g'],
    4.7, 2210, 120),
  new LinkDataModel(1, 'Electronics', 5, 'Phone Case', $r('app.media.product_phonecase'), 29,
    'Shock-absorbing case with raised edges to protect the screen and camera, and a soft grip finish.',
    ['Material: TPU + PC', 'Drop protection: 2 m', 'Wireless charging: supported', 'Colour: Coral red'],
    4.3, 958, 200),
  new LinkDataModel(2, 'Fashion', 6, 'Classic T-Shirt', $r('app.media.product_tshirt'), 59,
    'Soft 100% cotton crew-neck tee with a relaxed fit. A simple everyday basic that washes well.',
    ['Material: 100% cotton', 'Fit: regular', 'Sizes: S / M / L / XL', 'Care: machine wash 30 °C'],
    4.5, 3120, 80),
  new LinkDataModel(2, 'Fashion', 7, 'Denim Jacket', $r('app.media.product_jacket'), 249,
    'Classic denim jacket with metal buttons, two chest pockets and a durable, slightly stretchy weave.',
    ['Material: 98% cotton, 2% elastane', 'Fit: regular', 'Sizes: S / M / L / XL', 'Care: wash inside out'],
    4.6, 745, 25),
  new LinkDataModel(2, 'Fashion', 8, 'Running Shoes', $r('app.media.product_shoes'), 329,
    'Lightweight running shoes with a breathable knit upper and a cushioned sole for daily training.',
    ['Upper: breathable mesh', 'Sole: EVA foam + rubber', 'Weight: 260 g', 'Sizes: 38 - 45'],
    4.7, 1560, 35),
  new LinkDataModel(2, 'Fashion', 9, 'Baseball Cap', $r('app.media.product_cap'), 39,
    'Six-panel cotton cap with an adjustable strap at the back and a curved brim.',
    ['Material: cotton twill', 'Size: adjustable', 'Colour: Forest green', 'Care: hand wash'],
    4.2, 512, 150),
  new LinkDataModel(2, 'Fashion', 10, 'Backpack', $r('app.media.product_backpack'), 159,
    'Roomy 22 L backpack with a padded laptop sleeve, water-resistant fabric and comfortable shoulder straps.',
    ['Capacity: 22 L', 'Laptop: up to 15.6 in', 'Material: water-resistant nylon', 'Weight: 650 g'],
    4.6, 987, 48),
  new LinkDataModel(3, 'Home', 11, 'Ceramic Mug', $r('app.media.product_mug'), 25,
    'Hand-finished ceramic mug with a comfortable handle. Holds 350 ml and is dishwasher safe.',
    ['Capacity: 350 ml', 'Material: ceramic', 'Microwave safe: yes', 'Dishwasher safe: yes'],
    4.5, 1730, 300),
  new LinkDataModel(3, 'Home', 12, 'Desk Lamp', $r('app.media.product_lamp'), 89,
    'Warm-light LED desk lamp with three brightness levels and a stable weighted base. Easy on the eyes.',
    ['Light: warm white 3000 K', 'Power: 8 W LED', 'Levels: 3', 'Cable: 1.5 m USB-C'],
    4.4, 603, 60),
  new LinkDataModel(3, 'Home', 13, 'Throw Pillow', $r('app.media.product_pillow'), 45,
    'Plush decorative pillow with a removable cover. Adds a pop of colour to a sofa or bed.',
    ['Size: 45 x 45 cm', 'Cover: soft velvet (washable)', 'Filling: hypoallergenic fibre', 'Colour: Rose pink'],
    4.3, 421, 90),
  new LinkDataModel(3, 'Home', 14, 'Scented Candle', $r('app.media.product_candle'), 35,
    'Hand-poured soy candle in a glass jar with a calming vanilla and cedar scent. Burns for about 40 hours.',
    ['Wax: natural soy', 'Burn time: ~40 h', 'Scent: vanilla & cedar', 'Weight: 220 g'],
    4.8, 2051, 110),
  new LinkDataModel(3, 'Home', 15, 'Water Bottle', $r('app.media.product_bottle'), 49,
    'Double-wall stainless steel bottle. Keeps drinks cold for 24 hours or hot for 12 hours. Leak-proof lid.',
    ['Capacity: 600 ml', 'Material: 304 stainless steel', 'Cold: 24 h / Hot: 12 h', 'Weight: 320 g'],
    4.7, 1388, 75),
  new LinkDataModel(4, 'Accessories', 16, 'Sunglasses', $r('app.media.product_sunglasses'), 119,
    'Polarised sunglasses with UV400 lenses and a lightweight frame. Reduce glare for driving and outdoors.',
    ['Lens: polarised, UV400', 'Frame: TR90 (flexible)', 'Width: 142 mm', 'Includes: case and cloth'],
    4.4, 734, 55),
  new LinkDataModel(4, 'Accessories', 17, 'Leather Wallet', $r('app.media.product_wallet'), 99,
    'Slim wallet in genuine leather with 8 card slots, a coin pocket and RFID blocking.',
    ['Material: genuine leather', 'Card slots: 8', 'RFID blocking: yes', 'Size: 11 x 9 cm'],
    4.6, 892, 40),
  new LinkDataModel(4, 'Accessories', 18, 'Silk Scarf', $r('app.media.product_scarf'), 69,
    'Soft silk-blend scarf with a smooth drape and a subtle sheen. Wear it on the neck, in the hair or on a bag.',
    ['Material: silk blend', 'Size: 180 x 70 cm', 'Care: dry clean', 'Colour: Red with gold stripes'],
    4.3, 266, 0)
]
