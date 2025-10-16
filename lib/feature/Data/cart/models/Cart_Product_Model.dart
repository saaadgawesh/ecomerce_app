import 'package:ecommerce_app/core/models/Brand_Model.dart';
import 'package:ecommerce_app/core/models/Category_Model.dart';

class CartProductModel {
  final String id;
  final String title;
  final int quantity;
  final String imageCover;
  final categorymodel category;
  final Brand brand;
  final double ratingsAverage;

  const CartProductModel({
    required this.id,
    required this.title,
    required this.quantity,
    required this.imageCover,
    required this.category,
    required this.brand,
    required this.ratingsAverage,
  });

  factory CartProductModel.fromJson(Map<String, dynamic> json) =>
      CartProductModel(
        id: json['_id'] as String,
        title: json['title'] as String,
        quantity: json['quantity'] as int,
        imageCover: json['imageCover'] as String,
        category: categorymodel.fromJson(
          json['category'] as Map<String, dynamic>,
        ),
        brand: Brand.fromJson(json['brand'] as Map<String, dynamic>),
        ratingsAverage: (json['ratingsAverage'] as num).toDouble(),
      );
}
