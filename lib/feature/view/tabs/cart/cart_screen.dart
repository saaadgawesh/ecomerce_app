import 'package:ecommerce_app/core/resources/assets_manager.dart';
import 'package:ecommerce_app/core/resources/color_manager.dart';
import 'package:ecommerce_app/core/resources/styles_manager.dart';
import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:ecommerce_app/core/widget/error_indicator.dart';
import 'package:ecommerce_app/core/widget/loading_indicator.dart';
import 'package:ecommerce_app/feature/view/tabs/cart/cart_item.dart';
import 'package:ecommerce_app/feature/view/tabs/cart/total_price_and_checkout_botton.dart';
import 'package:ecommerce_app/feature/view_model/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_app/feature/view_model/cart_cubit/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends StatefulWidget {
  const CartScreen();

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late final _cartcubit = context.read<CartCubit>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _cartcubit.getcart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        title: Text(
          'Cart',
          style: getMediumStyle(fontSize: 20, color: ColorManager.text),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: ImageIcon(
              const AssetImage(IconsAssets.search),
              color: ColorManager.primary,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: ImageIcon(
              const AssetImage(IconsAssets.cart),
              color: ColorManager.primary,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(Insets.s14.sp),
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is GetCartloadingState) {
              return LoadingIndicator();
            } else if (state is GetCartErrorState) {
              return ErrorIndicator(message: 'error to get cart');
            } else {
              return Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      itemBuilder:
                          (_, __) => CartItem(
                            imagePath: ImageAssets.categoryCardImage,
                            title: 'Black',
                            price: 1500,
                            quantity: 1,
                            onDeleteTap: () {},
                            onDecrementTap: (value) {},
                            onIncrementTap: (value) {},
                            size: 40,
                            color: Colors.black,
                            colorName: 'Black',
                          ),
                      separatorBuilder:
                          (_, __) => SizedBox(height: Sizes.s12.h),
                      itemCount: 2,
                    ),
                  ),
                  TotalPriceAndCheckoutButton(
                    totalPrice: 1200,
                    checkoutButtonOnTap: () {},
                  ),
                  SizedBox(height: 10.h),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
