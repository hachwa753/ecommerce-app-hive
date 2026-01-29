import 'package:ecommerceapp/features/data/datasource/cart_datasource.dart';
import 'package:ecommerceapp/features/domain/model/cart.dart';
import 'package:ecommerceapp/features/domain/model/product.dart';
import 'package:ecommerceapp/features/domain/repo/cart_repo.dart';

class CartRepoImpl extends CartRepo {
  final CartDatasource datasource;
  CartRepoImpl(this.datasource);
  @override
  Future<void> addtoCart(Product product) {
    return datasource.addToCart(product);
  }

  @override
  Future<List<Cart>> getAllCarts() {
    return datasource.getALlCarts();
  }

  @override
  Future<void> removeCart(String id) {
    return datasource.removeFrmCart(id);
  }

  @override
  Future<void> decrementQty(String cartId) {
    return datasource.decrementQty(cartId);
  }

  @override
  Future<void> incrementQty(String catId) {
    return datasource.incrementQty(catId);
  }

  @override
  Future<void> toggleCart(String cartId) {
    return datasource.toggleCheckBox(cartId);
  }

  @override
  Future<void> selectAll(bool selectAll) {
    return datasource.selectAll(selectAll);
  }
}
