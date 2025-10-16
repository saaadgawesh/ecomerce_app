import 'package:flutter/material.dart';

class CarouselSliderimage extends StatelessWidget {
  const CarouselSliderimage({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(image, fit: BoxFit.cover, width: double.infinity),
    );
  }
}
