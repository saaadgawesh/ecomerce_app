import 'package:ecommerce_app/feature/Data/cart/domain/entity/Cart_Model_Entity.dart';
import 'package:ecommerce_app/feature/Data/cart/domain/mapper/Cart_Item_Mapper.dart';
import 'package:ecommerce_app/feature/Data/cart/models/CartModel.dart';

extension CartMapper on CartModel {
  CartModelEntity get toEntity => CartModelEntity(
    products: products.map((e) => e.toEntity).toList(),
    totalCartPrice: totalCartPrice,
  );
}
