import 'package:ecommerce_app/core/widget/ScaffoldApp.dart';
import 'package:ecommerce_app/feature/view/tabs/favourittab/favouritwidgt.dart';
import 'package:flutter/material.dart';

class favourittab extends StatelessWidget {
  const favourittab({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldApp(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              itemCount: 3,
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 18);
              },
              itemBuilder: (BuildContext context, int index) {
                return favouritwidgt();
              },
            ),
          ),
        ],
      ),
    );
  }
}
