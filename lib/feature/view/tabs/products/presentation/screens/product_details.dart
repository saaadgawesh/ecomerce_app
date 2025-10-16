import 'package:ecommerce_app/core/constants/Appcolor.dart';
import 'package:ecommerce_app/core/di/servicelocator/servicelocator.dart';
import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:ecommerce_app/core/resources/styles_manager.dart';
import 'package:ecommerce_app/core/widget/custom_elevated_button.dart';
import 'package:ecommerce_app/feature/view/tabs/products/presentation/widgets/product_counter.dart';
import 'package:ecommerce_app/feature/Data/product/domain/entity/product_entity.dart';
import 'package:ecommerce_app/feature/view/tabs/products/presentation/widgets/product_description.dart';
import 'package:ecommerce_app/feature/view/tabs/products/presentation/widgets/product_image.dart';
import 'package:ecommerce_app/feature/view/tabs/products/presentation/widgets/product_label.dart';
import 'package:ecommerce_app/feature/view/tabs/products/presentation/widgets/product_rating.dart';
import 'package:ecommerce_app/feature/view/tabs/products/presentation/widgets/product_slider.dart';
import 'package:ecommerce_app/feature/view_model/product_cubit/product_cubit.dart';
import 'package:ecommerce_app/feature/view_model/product_cubit/product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int _quantity = 1;
  final _productcubit = servicelocator.get<ProductCubit>();
  @override
  Widget build(BuildContext context) {
    final ProductEntity product =
        ModalRoute.of(context)!.settings.arguments as ProductEntity;
    return BlocProvider(
      create: (context) => _productcubit,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Appcolor.textfieldColor,
          centerTitle: true,
          title: Text(
            "product detalis",
            // style: getMediumStyle(color: ColorManager.appBarTitle)
            //     .copyWith(fontSize: 20.sp),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: ImageIcon(
                const AssetImage(IconsAssets.search),
                // color: ColorManager.primary,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.shopping_cart_outlined,
                color: ColorManager.primary,
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: 16.w,
              end: 16.w,
              bottom: 50.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductSlider(
                  items:
                      product.images
                          .map((e) => ProductImage(imageUrl: e))
                          .toList(),
                  initialIndex: 0,
                ),
                SizedBox(height: 24.h),
                ProductLabel(
                  name: product.title,

                  price: 'EGP ${product.priceAfterDiscount ?? product.price}',
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child: ProductRating(
                        buyers: '${product.sold}',
                        rating:
                            '${product.ratingsAverage}(${product.ratingsQuantity})',
                      ),
                    ),
                    ProductCounter(
                      onIncrement: (value) {
                        _quantity = value;
                        _productcubit.Onquantitychange();
                      },
                      onDecrement: (value) {
                        _quantity = value;
                        _productcubit.Onquantitychange();
                      },
                      counter: _quantity,
                    ),
                  ],
                ),

                SizedBox(height: 16.h),
                ProductDescription(description: product.description),
                // ProductSize(sizes: const [35, 38, 39, 40], onSelected: () {}),
                SizedBox(height: 20.h),
                // Text(
                //   'Color',
                //   style: getMediumStyle(
                //     color: ColorManager.appBarTitle,
                //   ).copyWith(fontSize: 18.sp),
                // ),
                // ProductColor(
                //   color: const [
                //     Colors.red,
                //     Colors.blueAccent,
                //     Colors.green,
                //     Colors.yellow,
                //   ],
                //   onSelected: () {},
                // ),
                SizedBox(height: 48.h),
                Row(
                  children: [
                    Column(
                      children: [
                        Text(
                          'Total price',
                          style: getMediumStyle(
                            color: ColorManager.primary.withOpacity(.6),
                          ).copyWith(fontSize: 18.sp),
                        ),
                        SizedBox(height: 12.h),
                        BlocBuilder<ProductCubit, ProductState>(
                          builder: (context, state) {
                            // if(){}
                            return Text(
                              'EGP${product.price * _quantity}',
                              style: getMediumStyle(
                                color: ColorManager.appBarTitle,
                              ).copyWith(fontSize: 18.sp),
                            );
                          },
                        ),
                      ],
                    ),
                    SizedBox(width: 33.w),
                    Expanded(
                      child: CustomElevatedButton(
                        label: 'Add to cart',
                        onTap: () {},
                        prefixIcon: Icon(
                          Icons.add_shopping_cart_outlined,
                          color: ColorManager.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
