import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/widget/ScaffoldApp.dart';
import 'package:ecommerce_app/core/widget/custom_CarouselSliderimage.dart';
import 'package:ecommerce_app/feature/view/tabs/amazonlikepage/ui/amazon_Item.dart';
import 'package:ecommerce_app/feature/view/tabs/amazonlikepage/ui/amazon_container.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Amazontab extends StatefulWidget {
  const Amazontab({super.key});

  @override
  State<Amazontab> createState() => _AmazontabState();
}

class _AmazontabState extends State<Amazontab> {
  int index1 = 0;
  List<CarouselSliderimage> carselslider = [
    CarouselSliderimage(image: ImageAssets.carouselSlider1),

    CarouselSliderimage(image: ImageAssets.carouselSlider2),

    CarouselSliderimage(image: ImageAssets.carouselSlider3),
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 8,
      child: ScaffoldApp(
        child: Column(
          children: [
            CarouselSlider.builder(
              itemCount: 3,
              itemBuilder: (context, index, realIndex) {
                return carselslider[index];
              },
              options: CarouselOptions(
                onPageChanged: (index, reason) {
                  setState(() {
                    index1 = index;
                  });
                },
                height: 130,

                viewportFraction: 0.8,
                initialPage: 0,
                enableInfiniteScroll: true,
                reverse: false,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 3),
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeCenterPage: true,
                enlargeFactor: 0.3,

                scrollDirection: Axis.horizontal,
              ),
            ),

            SizedBox(height: 10),
            Center(
              child: SmoothPageIndicator(
                controller: PageController(initialPage: index1),
                count: 3,
                effect: WormEffect(
                  activeDotColor: Color.fromARGB(255, 88, 133, 178),
                  dotHeight: 18,
                  dotWidth: 18,
                ),
                onDotClicked: (index) {},
              ),
            ),
            Container(
              padding: const EdgeInsets.only(top: 10),
              child: TabBar(
                dividerColor: Appcolor.transparent,
                tabAlignment: TabAlignment.start,
                isScrollable: true, // ✅ يخلي التابات تتحرك يمين/شمال
                indicatorColor: Color.fromARGB(255, 88, 133, 178),
                labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                labelColor: Appcolor.textfieldColor,
                unselectedLabelColor: Colors.grey,
                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
                tabs: [
                  Tab(child: Amazoncontainer(text: 'Men’s Fashion')),
                  Tab(child: Amazoncontainer(text: 'Women’sFashion')),
                  Tab(child: Amazoncontainer(text: 'Skincare')),
                  Tab(child: Amazoncontainer(text: 'Beauty')),
                  Tab(child: Amazoncontainer(text: 'Headphones')),
                  Tab(child: Amazoncontainer(text: 'Cameras')),
                  Tab(child: Amazoncontainer(text: 'Laptops &Electronics')),
                  Tab(child: Amazoncontainer(text: 'Baby & Toys')),
                ],
              ),
            ),

            Expanded(
              child: Container(
                padding: const EdgeInsets.only(top: 45),
                child: const TabBarView(
                  children: [
                    AmazonItem(),
                    AmazonItem(),
                    AmazonItem(),
                    AmazonItem(),

                    AmazonItem(),
                    AmazonItem(),
                    AmazonItem(),
                    AmazonItem(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
