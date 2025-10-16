import 'package:ecommerce_app/feature/Data/cart/domain/entity/Cart_Product_model_Entity.dart';
import 'package:ecommerce_app/feature/Data/cart/models/Cart_Product_Model.dart';

extension CartProductMapper on CartProductModel {
  CartProductModelEntity get toEntity => CartProductModelEntity(
    id: id,
    title: title,
    imageCover: imageCover,
    ratingsAverage: ratingsAverage,
  );
}
