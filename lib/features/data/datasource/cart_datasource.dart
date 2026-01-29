import 'package:ecommerceapp/features/domain/model/cart.dart';
import 'package:ecommerceapp/features/domain/model/product.dart';
import 'package:hive/hive.dart';

class CartDatasource {
  final List<Cart> _cart = [];

  List<Cart> get cart => _cart;
  final Box<Cart> cartBox = Hive.box<Cart>("cartBox");
  Future<List<Cart>> getALlCarts() async {
    // return _cart;
    return cartBox.values.toList();
  }

  Future<void> addToCart(Product product) async {
    // final exists = _cart.any((e) => e.product.id == product.id);
    final exists = cartBox.values.any((e) => e.product.id == product.id);
    if (!exists) {
      final cart = Cart(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        product: product,
        quantity: 1,
        isSelect: false,
      );
      // _cart.add(cart);

      await cartBox.put(cart.id, cart);
    }
  }

  Future<void> removeFrmCart(String id) async {
    // _cart.removeWhere((e) => e.id == id);
    await cartBox.delete(id);
  }

  Future<void> incrementQty(String cartId) async {
    final cart = cartBox.get(cartId);
    if (cart != null) {
      final updatedCart = cart.copyWith(quantity: cart.quantity + 1);
      await cartBox.put(cartId, updatedCart);
    }

    // final index = _cart.indexWhere((e) => e.id == cartId);
    // if (index != -1) {
    //   final cart = _cart[index];
    //   _cart[index] = cart.copyWith(quantity: cart.quantity + 1);
    // }
  }

  Future<void> decrementQty(String cartId) async {
    final cart = cartBox.get(cartId);
    if (cart != null && cart.quantity > 1) {
      final updatedCart = cart.copyWith(quantity: cart.quantity - 1);
      await cartBox.put(cartId, updatedCart);
    }

    // final index = _cart.indexWhere((e) => e.id == cartId);
    // if (index != -1) {
    //   final cart = _cart[index];

    //   if (cart.quantity > 1) {
    //     _cart[index] = cart.copyWith(quantity: cart.quantity - 1);
    //   }
    // }
  }

  Future<void> toggleCheckBox(String id) async {
    // final index = _cart.indexWhere((e) => e.product.id == id);
    // if (index != -1) {
    //   _cart[index] = _cart[index].copyWith(isSelect: false);
    // }

    final cart = cartBox.values.firstWhere((e) => e.product.id == id);
    if (cart != null) {
      final updatedCart = cart.copyWith(isSelect: !cart.isSelect);
      await cartBox.put(cart.id, updatedCart);
    }
  }

  Future<void> selectAll(bool selectAll) async {
    final updatedMap = Map.fromEntries(
      cartBox.values.map(
        (e) => MapEntry(e.id, e.copyWith(isSelect: selectAll)),
      ),
    );

    await cartBox.putAll(updatedMap);

    // _cart.map((e) => e.copyWith(isSelect: selectAll));
  }
}
