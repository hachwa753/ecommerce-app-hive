import 'package:ecommerceapp/features/domain/model/cart.dart';
import 'package:ecommerceapp/features/domain/model/product.dart';

abstract class CartRepo {
  Future<List<Cart>> getAllCarts();
  Future<void> addtoCart(Product product);
  Future<void> removeCart(String id);
  Future<void> incrementQty(String catId);
  Future<void> decrementQty(String cartId);
  Future<void> toggleCart(String cartId);
  Future<void> selectAll(bool selectAll);
}
