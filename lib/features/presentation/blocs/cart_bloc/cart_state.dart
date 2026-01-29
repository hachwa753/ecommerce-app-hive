// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'cart_bloc.dart';

enum CartStaus { initial, loading, loaded, failure }

class CartState extends Equatable {
  final CartStaus cartStaus;
  final List<Cart> carts;
  final String? msz;
  const CartState({
    this.cartStaus = CartStaus.initial,
    this.carts = const [],
    this.msz,
  });

  @override
  List<Object?> get props => [cartStaus, carts, msz];

  CartState copyWith({CartStaus? cartStaus, List<Cart>? carts, String? msz}) {
    return CartState(
      cartStaus: cartStaus ?? this.cartStaus,
      carts: carts ?? this.carts,
      msz: msz ?? this.msz,
    );
  }

  double get totalAmount => carts
      .where((e) => e.isSelect == true)
      .fold(0.0, (sum, e) => sum + (e.product.price * e.quantity));
}
