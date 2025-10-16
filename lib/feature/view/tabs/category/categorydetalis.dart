import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/widget/custom_CarouselSliderimage.dart';
import 'package:ecommerce_app/core/widget/dfaultcontainr.dart';
import 'package:flutter/material.dart';

class Categorydetalis extends StatelessWidget {
  const Categorydetalis({super.key});

  @override
  Widget build(BuildContext context) {
    int slctdindx = 0;
    List<CarouselSliderimage> carselslider = [
      CarouselSliderimage(image: (ImageAssets.carouselSlider1)),
      CarouselSliderimage(image: (ImageAssets.carouselSlider2)),
      CarouselSliderimage(image: (ImageAssets.carouselSlider3)),
    ];
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Appcolor.textfieldColor,
        actions: [
          Row(
            children: [
              Icon(Icons.search),
              SizedBox(width: 20),
              Icon(Icons.safety_check),
            ],
          ),
        ],
        title: Text('product dtalis'),
        centerTitle: true,
        leading: Icon(Icons.arrow_back),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 160,
            width: 370,
            child: PageView.builder(
              itemCount: carselslider.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => carselslider[index],
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('data'), Text('data')],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('data'),
              Text('data'),
              Icon(Icons.abc),
              Icon(Icons.abc),
            ],
          ),
          SizedBox(height: 15),
          Text("dscription"),
          Text(
            "This collection of texture images brings a unique touch to any design. It helps you enhance the atmosphere of your projects, adding depth and character.",
          ),
          SizedBox(height: 15),
          Text("size"),
          SizedBox(height: 7),
          SizedBox(
            height: 40,
            width: double.infinity,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox();
              },
              itemBuilder: (BuildContext context, int index) {
                return DefaultContainer(child: Text('32'));
              },
            ),
          ),
          SizedBox(height: 15),
          Text("color"),
          SizedBox(height: 7),
          SizedBox(
            height: 40,
            width: double.infinity,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox();
              },
              itemBuilder: (BuildContext context, int index) {
                return DefaultContainer(child: Text(''));
              },
            ),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Column(children: [Text('total pric'), Text('pound 3500')]),
              SizedBox(width: 50),

              Container(
                height: 40,

                width: 230,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  color: Appcolor.redcolor,
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: ImageIcon(AssetImage('assets/images/Logo.png')),
                    ),
                    SizedBox(width: 50),
                    Text('add to card'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
