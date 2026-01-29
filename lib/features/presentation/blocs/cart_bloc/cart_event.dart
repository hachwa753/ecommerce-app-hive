part of 'cart_bloc.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class LoadCartsEvent extends CartEvent {}

class AddToCartEvent extends CartEvent {
  final Product product;

  const AddToCartEvent(this.product);
}

class RemoveFrmCartEvent extends CartEvent {
  final String id;

  const RemoveFrmCartEvent(this.id);
}

class DecrementQtyEvent extends CartEvent {
  final String id;

  const DecrementQtyEvent(this.id);
}

class IncrementQtyEvent extends CartEvent {
  final String id;

  const IncrementQtyEvent(this.id);
}

class ToggleCartEvent extends CartEvent {
  final String id;

  const ToggleCartEvent(this.id);
}

class SelectAllCartEvent extends CartEvent {
  final bool selectAll;

  const SelectAllCartEvent(this.selectAll);
}
