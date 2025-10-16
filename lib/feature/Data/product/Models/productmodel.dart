import '../../../../core/models/Brand_Model.dart';
import '../../../../core/models/Category_Model.dart';

class ProductModel {
  final int sold;
  final List<String> images;

  final int ratingsQuantity;
  final String id;
  final String title;
  final String slug;
  final String description;
  final int quantity;
  final int price;
  final int priceAfterDiscount;
  final String imageCover;
  final categorymodel category;
  final Brand brand;
  final double ratingsAverage;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProductModel({
    required this.sold,
    required this.images,

    required this.ratingsQuantity,
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    required this.quantity,
    required this.price,
    required this.priceAfterDiscount,
    required this.imageCover,
    required this.category,
    required this.brand,
    required this.ratingsAverage,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is double) return value;
      if (value is int) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    return ProductModel(
      sold: parseInt(json['sold']),
      images:
          (json['images'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],

      ratingsQuantity: parseInt(json['ratingsQuantity']),
      id: json['_id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      quantity: parseInt(json['quantity']),
      price: parseInt(json['price']),
      priceAfterDiscount: parseInt(json['priceAfterDiscount']),
      imageCover: json['imageCover']?.toString() ?? '',
      category: categorymodel(id: '', name: '', slug: '', image: ''),
      brand: Brand(id: '', name: '', slug: '', image: ''),
      ratingsAverage: parseDouble(json['ratingsAverage']),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}
