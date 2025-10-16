import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:flutter/material.dart';

class ErrorIndicator extends StatelessWidget {
  const ErrorIndicator({super.key, required this.message});
  final String message;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.06,
      width: MediaQuery.of(context).size.width * 0.6,
      decoration: BoxDecoration(color: Appcolor.redcolor),
      child: Text(' data not found'),
    );
  }
}
