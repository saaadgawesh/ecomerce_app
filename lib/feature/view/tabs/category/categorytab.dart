import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:ecommerce_app/core/di/servicelocator/servicelocator.dart';
import 'package:ecommerce_app/core/widget/custom_CarouselSliderimage.dart';
import 'package:ecommerce_app/core/widget/error_indicator.dart';
import 'package:ecommerce_app/core/widget/ScaffoldApp.dart';
import 'package:ecommerce_app/core/widget/loading_indicator.dart';
import 'package:ecommerce_app/feature/view/tabs/category/category_item.dart';
import 'package:ecommerce_app/feature/view_model/category_cubit/category_cubit.dart';
import 'package:ecommerce_app/feature/view_model/category_cubit/category_state_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Categorytab extends StatefulWidget {
  @override
  State<Categorytab> createState() => _CategorytabState();
}

class _CategorytabState extends State<Categorytab> {
  int indx = 0;
  late final CategoryCubit _categorycubit; // حط المتغير هنا

  // @override
  // void initState() {
  //   // حط initState هنا مش جوا build
  //   super.initState();
  //   _categorycubit = servicelocator.get<CategoryCubit>()..getCategories();
  // }
  @override
  void initState() {
    // هنا الـ initState - خارج build method
    super.initState();

    _categorycubit = servicelocator.get<CategoryCubit>();
  }

  @override
  Widget build(BuildContext context) {
    List<CarouselSliderimage> carselslider = [
      CarouselSliderimage(image: 'assets/images/carousel_slider_1.png'),
      CarouselSliderimage(image: 'assets/images/carousel_slider_2.png'),
      CarouselSliderimage(image: 'assets/images/carousel_slider_3.png'),
    ];

    TextEditingController sarchcontrollr = TextEditingController();

    return ScaffoldApp(
      child: Column(
        children: [
          Row(
            children: [
              Container(),
              Expanded(
                // width: double.infinity,
                child: CarouselSlider.builder(
                  itemCount: carselslider.length,
                  itemBuilder: (context, index, realIndex) {
                    return carselslider[index];
                  },
                  options: CarouselOptions(
                    onPageChanged: (index, reason) {
                      setState(() {
                        indx = index;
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
              ),
            ],
          ),
          SizedBox(height: 10),
          Center(
            child: SmoothPageIndicator(
              controller: PageController(initialPage: indx),
              count: 3,
              effect: WormEffect(
                activeDotColor: Appcolor.blueColor,
                dotHeight: 18,
                dotWidth: 18,
              ),
              onDotClicked: (index) {},
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text('catgories'), Text('view all')],
            ),
          ),
          SizedBox(
            height: 210,
            child: BlocProvider(
              create: (context) => _categorycubit,
              child: BlocBuilder<CategoryCubit, CategoryState>(
                builder: (context, state) {
                  if (state is Categoryloading) {
                    return LoadingIndicator();
                  } else if (state is CategoryError) {
                    return ErrorIndicator(message: '');
                  } else if (state is CategorySuccess) {
                    return GridView.builder(
                      scrollDirection: Axis.horizontal,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 5,

                            crossAxisSpacing: 5,
                          ),
                      itemCount: state.categories.length,
                      itemBuilder: (context, index) {
                        return CategoryItem(state.categories[index]);
                      },
                    );
                  } else {
                    return SizedBox();
                  }
                },
              ),
            ),
          ),
          Text('Home aplicance'),
        ],
      ),
    );
  }
}
