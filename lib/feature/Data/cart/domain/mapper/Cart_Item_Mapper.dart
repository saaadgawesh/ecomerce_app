import 'package:ecommerce_app/feature/Data/cart/domain/entity/Cart_Item_Entity.dart';
import 'package:ecommerce_app/feature/Data/cart/domain/mapper/Cart_Product_Mapper.dart';
import 'package:ecommerce_app/feature/Data/cart/models/Cart_Item.dart';

extension CartItemMapper on CartItem {
  CartItemEntity get toEntity => CartItemEntity(
    count: count,
    id: id,
    product: product.toEntity,
    price: price,
  );
}
