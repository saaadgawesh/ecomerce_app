import 'package:ecommerce_app/feature/Data/category/domain/useCases/get_categories.dart';
import 'package:ecommerce_app/feature/view_model/category_cubit/category_state_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit(this._getCategories) : super(CategoryInitial()) {
    getCategories();
  }
  final GetCategories _getCategories;

  Future<void> getCategories() async {
    final result = await _getCategories();

    result.fold(
      (failure) {
        emit(CategoryError(failure.message));
      },
      (products) {
        emit(CategorySuccess(products));
      },
    );
  }
}

//  print("🔵 [Cubit] getproducts called, categoryId = $categoryId");
//  print("🟠 [Cubit] Cubit is already closed, return");
//  print("🔵 [Cubit] State: LoadingProduct emitted");
//  print("🔵 [Cubit] Result from _getProduct: $result");
//  print("🔴 [Cubit] Error: ${failure.message}");
//  print("🟢 [Cubit] Success: Products length = ${products.length}");
