import 'package:ecommerce_app/core/models/metadata.dart';
import 'package:ecommerce_app/feature/Data/product/Models/productmodel.dart';

class ProductResponce {
  int results;
  Metadata metadata;
  List<ProductModel> data;

  ProductResponce({
    required this.results,
    required this.metadata,
    required this.data,
  });

  factory ProductResponce.fromJson(Map<String, dynamic> json) {
    return ProductResponce(
      results: json['results'] as int,
      metadata: Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
      data:
          (json['data'] as List<dynamic>)
              .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }
}
