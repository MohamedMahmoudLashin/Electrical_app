class Product {
  final int id;
  final int price;
  final String title;
  final String subTitle;
  final String descriptions;
  final String image;

  Product({
    required this.id,
    required this.price,
    required this.title,
    required this.subTitle,
    required this.descriptions,
    required this.image,
  });
}


List<Product> products = [
  Product(
    id : 1,
    price :59,
    title : "air pods",
    subTitle :"high quality",
    image : "assets/airpod.png",
      descriptions : "beast product "
),
  Product(
      id : 2,
      price :1099,
      title : "mobile",
      subTitle :"high quality",
      image : "assets/mobile.png",
      descriptions : "beast product "
  ),
  Product(
      id : 3,
      price :39,
      title : "glasses",
      subTitle :"high quality",
      image : "assets/class.png",
      descriptions : "beast product "
  ),
  Product(
      id : 4,
      price :10,
      title : "speaker",
      subTitle :"high quality",
      image : "assets/speaker.png",
      descriptions : "beast product "
  ),
  Product(
      id : 5,
      price :1099,
      title : "headset",
      subTitle :"high quality",
      image : "assets/headset.png",
      descriptions : "beast product "
  ),
  Product(
      id : 6,
      price :1099,
      title : "headset",
      subTitle :"high quality",
      image : "assets/headset.png",
      descriptions : "beast product "
  ),
];