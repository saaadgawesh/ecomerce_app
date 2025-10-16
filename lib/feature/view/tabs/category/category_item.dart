import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:ecommerce_app/core/routes/routes.dart';
import 'package:ecommerce_app/feature/Data/category/domain/entities/category.dart';
import 'package:flutter/material.dart';

class CategoryItem extends StatefulWidget {
  const CategoryItem(this.category, {super.key});
  final Category category;

  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {
  static const String routname = 'categoryitem';
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          () => Navigator.of(
            context,
          ).pushNamed(Routes.products, arguments: widget.category.id),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: Appcolor.greencolor,
            backgroundImage: NetworkImage(widget.category.imageurl),
          ),

          Text(
            widget.category.name,
            style: TextStyle(color: Colors.black, fontSize: 13),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
