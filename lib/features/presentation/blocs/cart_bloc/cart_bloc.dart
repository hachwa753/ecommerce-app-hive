import 'package:bloc/bloc.dart';
import 'package:ecommerceapp/features/domain/model/cart.dart';
import 'package:ecommerceapp/features/domain/model/product.dart';
import 'package:ecommerceapp/features/domain/repo/cart_repo.dart';
import 'package:equatable/equatable.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepo repo;
  CartBloc(this.repo) : super(CartState()) {
    on<LoadCartsEvent>(_loadCarts);
    on<AddToCartEvent>(_addToCart);
    on<RemoveFrmCartEvent>(_removeFrmCart);
    on<IncrementQtyEvent>(_incrementQty);
    on<DecrementQtyEvent>(_decrementQty);
    on<ToggleCartEvent>(_toggleEvent);
    on<SelectAllCartEvent>(_selectAll);
  }

  void _loadCarts(LoadCartsEvent event, Emitter<CartState> emit) async {
    emit(state.copyWith(cartStaus: CartStaus.loading));
    try {
      final carts = await repo.getAllCarts();
      emit(state.copyWith(cartStaus: CartStaus.loaded, carts: carts));
    } catch (e) {
      emit(
        state.copyWith(
          cartStaus: CartStaus.failure,
          msz: "Carts failed to load",
        ),
      );
    }
  }

  void _addToCart(AddToCartEvent event, Emitter<CartState> emit) async {
    final carts = List.of(state.carts);
    carts.add(
      Cart(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        product: event.product,
        quantity: 1,
        isSelect: false,
      ),
    );
    emit(state.copyWith(cartStaus: CartStaus.loaded, carts: carts));
    try {
      await repo.addtoCart(event.product);
    } catch (e) {
      emit(
        state.copyWith(
          carts: List.from(state.carts),
          cartStaus: CartStaus.failure,
          msz: e.toString(),
        ),
      );
    }
  }

  void _removeFrmCart(RemoveFrmCartEvent event, Emitter<CartState> emit) async {
    final carts = List.of(state.carts);
    carts.removeWhere((e) => e.id == event.id);
    emit(state.copyWith(carts: carts, cartStaus: CartStaus.loaded));
    try {
      await repo.removeCart(event.id);
      emit(state.copyWith(cartStaus: CartStaus.loaded));
    } catch (e) {
      emit(
        state.copyWith(
          carts: List.of(state.carts),
          cartStaus: CartStaus.failure,
          msz: e.toString(),
        ),
      );
    }
  }

  void _incrementQty(IncrementQtyEvent event, Emitter<CartState> emit) async {
    final carts =
        state.carts.map((e) {
          if (e.id == event.id) {
            return e.copyWith(quantity: e.quantity + 1);
          }
          return e;
        }).toList();
    emit(state.copyWith(cartStaus: CartStaus.loaded, carts: carts));

    try {
      await repo.incrementQty(event.id);
    } catch (e) {
      emit(state.copyWith(cartStaus: CartStaus.failure, carts: state.carts));
    }
  }

  void _decrementQty(DecrementQtyEvent event, Emitter<CartState> emit) async {
    final carts =
        state.carts.map((e) {
          if (e.id == event.id && e.quantity > 1) {
            return e.copyWith(quantity: e.quantity - 1);
          }
          return e;
        }).toList();
    emit(state.copyWith(carts: carts, cartStaus: CartStaus.loaded));
    try {
      await repo.decrementQty(event.id);
    } catch (e) {
      emit(
        state.copyWith(
          carts: state.carts,
          cartStaus: CartStaus.failure,
          msz: e.toString(),
        ),
      );
    }
  }

  void _toggleEvent(ToggleCartEvent event, Emitter<CartState> emit) async {
    final carts =
        state.carts.map((e) {
          if (e.id == event.id) {
            return e.copyWith(isSelect: !e.isSelect);
          }
          return e;
        }).toList();

    emit(state.copyWith(cartStaus: CartStaus.loaded, carts: carts));
    try {
      repo.toggleCart(event.id);
    } catch (e) {
      emit(
        state.copyWith(
          carts: state.carts,
          cartStaus: CartStaus.failure,
          msz: e.toString(),
        ),
      );
    }
  }

  void _selectAll(SelectAllCartEvent event, Emitter<CartState> emit) async {
    final updated =
        state.carts.map((e) => e.copyWith(isSelect: event.selectAll)).toList();
    emit(state.copyWith(carts: updated, cartStaus: CartStaus.loaded));

    try {
      await repo.selectAll(event.selectAll);
    } catch (e) {
      emit(state.copyWith(cartStaus: CartStaus.failure, msz: e.toString()));
    }
  }
}
