import 'package:ecommerce_app/feature/Data/product/repository/product_impl_repository.dart';
import 'package:ecommerce_app/feature/view_model/product_cubit/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProductCubit extends Cubit<ProductState> {
  final ProductImplRepository repository;

  ProductCubit(this.repository) : super(ProductInitial());

  Future<void> getProducts({String? categoryId}) async {
    if (isClosed) {
      return;
    }

    emit(ProductLoading());

    final result = await repository.getProducts(categoryId: categoryId);

    result.fold(
      (failure) {
        emit(ProductError(failure.message));
      },
      (products) {
        emit(ProductLoaded(products));
      },
    );
  }

  void Onquantitychange() => emit(Quantitychange());
}

//  print("🔵 [Cubit] getproducts called, categoryId = $categoryId");
//  print("🟠 [Cubit] Cubit is already closed, return");
//  print("🔵 [Cubit] State: LoadingProduct emitted");
//  print("🔵 [Cubit] Result from _getProduct: $result");
//  print("🔴 [Cubit] Error: ${failure.message}");
//  print("🟢 [Cubit] Success: Products length = ${products.length}");
