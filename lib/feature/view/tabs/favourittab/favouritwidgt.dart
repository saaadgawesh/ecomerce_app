import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:flutter/material.dart';

class favouritwidgt extends StatelessWidget {
  const favouritwidgt({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Appcolor.sidebarColor,
        borderRadius: BorderRadius.circular(15),
      ),
      height: 100,
      width: MediaQuery.of(context).size.width,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(20)),
            child: Image.asset(
              'assets/images/Logo.png',
              fit: BoxFit.cover,
              height: 100,
              width: 145,
            ),
          ),

          Column(
            children: [
              Row(
                children: [
                  Text('Nike Air Jordon'),
                  SizedBox(width: 50),
                  Icon(Icons.favorite, color: Appcolor.redcolor),
                ],
              ),

              Row(
                children: [
                  Text('Orange  Size: 40'),
                  SizedBox(width: 50),
                  Icon(Icons.abc),
                ],
              ),
              Row(
                children: [
                  Text('EGP 3,500'),
                  SizedBox(width: 52),
                  Icon(Icons.abc),
                  Icon(Icons.abc),
                  Icon(Icons.abc),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
