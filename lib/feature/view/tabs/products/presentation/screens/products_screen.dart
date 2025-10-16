import 'package:ecommerce_app/core/resources/values_manager.dart';
import 'package:ecommerce_app/core/di/servicelocator/servicelocator.dart';
import 'package:ecommerce_app/core/widget/ScaffoldApp.dart';
import 'package:ecommerce_app/core/widget/error_indicator.dart';
import 'package:ecommerce_app/core/widget/loading_indicator.dart';
import 'package:ecommerce_app/feature/view/tabs/products/presentation/widgets/product_item.dart';
import 'package:ecommerce_app/feature/view_model/product_cubit/product_cubit.dart';
import 'package:ecommerce_app/feature/view_model/product_cubit/product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late final ProductCubit _productCubit;
  @override
  void initState() {
    // هنا الـ initState - خارج build method
    super.initState();
    _productCubit = servicelocator.get<ProductCubit>()..getProducts();
  }

  @override
  Widget build(BuildContext context) {
    final categoryId = ModalRoute.of(context)!.settings.arguments as String;

    return ScaffoldApp(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlocProvider(
            create: (context) => _productCubit,
            child: BlocBuilder<ProductCubit, ProductState>(
              builder: (context, state) {
                if (state is ProductLoading) {
                  return LoadingIndicator();
                } else if (state is ProductError) {
                  return ErrorIndicator(
                    message: 'error in get product xxxxxxxxxxxxxxxxxxxx',
                  );
                } else if (state is ProductLoaded) {
                  return Expanded(
                    child: GridView.builder(
                      padding: EdgeInsets.all(Insets.s16.sp),
                      itemCount: state.products.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 7 / 9,
                      ),
                      itemBuilder:
                          (_, index) =>
                              ProductItem(product: state.products[index]),
                      scrollDirection: Axis.vertical,
                    ),
                  );
                } else {
                  return Center(child: Text('no data found'));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
