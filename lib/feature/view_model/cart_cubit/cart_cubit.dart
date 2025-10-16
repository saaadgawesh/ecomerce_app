import 'package:ecommerce_app/feature/Data/cart/domain/entity/Cart_Model_Entity.dart';
import 'package:ecommerce_app/feature/Data/cart/domain/usecases/Add_to_cart.dart';
import 'package:ecommerce_app/feature/Data/cart/domain/usecases/Delete_From_Cart.dart';
import 'package:ecommerce_app/feature/Data/cart/domain/usecases/Get_Cart.dart';
import 'package:ecommerce_app/feature/Data/cart/domain/usecases/Update_Cart.dart';
import 'package:ecommerce_app/feature/view_model/cart_cubit/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CartCubit extends Cubit<CartState> {
  CartCubit(
    this._addToCart,
    this._deleteFromCart,
    this._getCart,
    this._updateCart,
  ) : super(CartInitialState());

  final AddToCart _addToCart;
  final DeleteFromCart _deleteFromCart;
  final UpdateCart _updateCart;
  final GetCart _getCart;
  late CartModelEntity _cartModelEntity;

  Future<void> addtocart(String productId) async {
    emit(AddtoCartLoadingState());
    final res = await _addToCart.call(productId);
    res.fold(
      (failure) {
        emit(AddtoCartErrorState(failure.message));
      },
      (addToCart) {
        emit(AddtoCartSuccessState());
      },
    );
  }

  Future<void> getcart() async {
    emit(GetCartloadingState());
    final res = await _getCart.call();

    res.fold(
      (failure) {
        emit(GetCartErrorState(failure.message));
      },
      (getCart) {
        _cartModelEntity = getCart;
        emit(GetCartSuccessState());
      },
    );
  }

  Future<void> updatecart(String productId, int quantity) async {
    emit(UpdateCartLoadingState());
    final res = await _updateCart.call(productId, quantity);
    res.fold(
      (failure) {
        emit(UpdateCartErrorState(failure.message));
      },
      (updateCart) {
        _cartModelEntity = updateCart;
        emit(UpdateCartSuccessState());
      },
    );
  }

  deletefromcart(String productId) async {
    emit(DeletefromCartLoadingState());
    final res = await _deleteFromCart.call(productId);
    res.fold(
      (failure) {
        emit(DeletefromCartErrorState(failure.message));
      },
      (deleteFromCart) {
        _cartModelEntity = deleteFromCart;
        emit(DeletefromCartSuccessState());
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
