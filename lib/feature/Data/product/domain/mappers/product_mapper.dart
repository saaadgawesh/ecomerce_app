import 'package:ecommerce_app/feature/Data/product/domain/entity/product_entity.dart';
import 'package:ecommerce_app/feature/Data/product/Models/productmodel.dart';

extension ProductMapper on ProductModel {
  ProductEntity toEntity() => ProductEntity(
    sold: sold,
    images: images,
    ratingsQuantity: ratingsQuantity,
    id: id,
    title: title,
    slug: slug,
    description: description,
    quantity: quantity,
    price: price,
    imageCover: imageCover,
    ratingsAverage: ratingsAverage,
  );
}
