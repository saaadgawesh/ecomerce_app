import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/widget/defaultTextformfield.dart';
import 'package:ecommerce_app/feature/view/tabs/cart/cart_screen.dart';

import 'package:flutter/material.dart';

class ScaffoldApp extends StatelessWidget {
  const ScaffoldApp({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    TextEditingController sarchcontrollr = TextEditingController();

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Appcolor.textfieldColor,
          title: Image.asset(ImageAssets.AmazonImage, height: 90),
          centerTitle: true,
        ),
        body: Column(
          children: [
            // 🔍 شريط البحث + الايكونة
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    child: defaulttextformfield(
                      Icon(Icons.search),
                      prficon: Icon(Icons.search),
                      controller: sarchcontrollr,
                      hinttext: 'What do you search for?',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'search is required';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => CartScreen()),
                    );
                  },
                  icon: ImageIcon(AssetImage(IconsAssets.cart)),
                ),
              ],
            ),

            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
