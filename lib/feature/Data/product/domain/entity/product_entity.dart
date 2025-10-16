class ProductEntity {
  int sold;
  List<String> images;
  int ratingsQuantity;
  String id;
  String title;
  String slug;
  String description;
  int quantity;
  int price;
  String imageCover;
  double ratingsAverage;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? priceAfterDiscount;
  List<dynamic>? availableColors;

  ProductEntity({
    required this.sold,
    required this.images,
    required this.ratingsQuantity,
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    required this.quantity,
    required this.price,
    required this.imageCover,
    required this.ratingsAverage,
    this.createdAt,
    this.updatedAt,
    this.priceAfterDiscount,
    this.availableColors,
  });
}
