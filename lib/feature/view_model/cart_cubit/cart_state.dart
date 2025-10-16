abstract class CartState {}

class CartInitialState extends CartState {}

class AddtoCartLoadingState extends CartState {}

class AddtoCartSuccessState extends CartState {}

class AddtoCartErrorState extends CartState {
  final String message;
  AddtoCartErrorState(this.message);
}

class DeletefromCartLoadingState extends CartState {}

class DeletefromCartSuccessState extends CartState {}

class DeletefromCartErrorState extends CartState {
  final String message;
  DeletefromCartErrorState(this.message);
}

class UpdateCartSuccessState extends CartState {}

class UpdateCartErrorState extends CartState {
  final String message;
  UpdateCartErrorState(this.message);
}

class UpdateCartLoadingState extends CartState {}

class GetCartSuccessState extends CartState {}

class GetCartErrorState extends CartState {
  final String message;

  GetCartErrorState(this.message);
}

class GetCartloadingState extends CartState {}
