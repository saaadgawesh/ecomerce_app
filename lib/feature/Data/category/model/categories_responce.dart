import 'package:ecommerce_app/core/models/Category_Model.dart';
import 'package:ecommerce_app/core/models/metadata.dart';

class CategoriesResponce {
  final int results;
  final Metadata metadata;
  final List<categorymodel> categories;

  const CategoriesResponce({
    required this.results,
    required this.metadata,
    required this.categories,
  });

  factory CategoriesResponce.fromJson(Map<String, dynamic> json) {
    return CategoriesResponce(
      results: json['results'] as int,
      metadata: Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
      categories:
          (json['data'] as List<dynamic>)
              .map((e) => categorymodel.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }
}
