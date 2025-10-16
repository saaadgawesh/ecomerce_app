import 'package:ecommerce_app/core/models/Category_Model.dart';
import 'package:ecommerce_app/feature/Data/category/domain/entities/category.dart';

extension CategoryMapper on categorymodel {
  Category get toEntity => Category(name: name, imageurl: image, id: id);
}
