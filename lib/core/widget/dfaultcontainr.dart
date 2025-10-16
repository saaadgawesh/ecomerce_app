import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:flutter/material.dart';

class DefaultContainer extends StatelessWidget {
  const DefaultContainer({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Appcolor.greencolor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: child,
    );
  }
}
