import 'package:ecommerceapp/features/presentation/blocs/cart_bloc/cart_bloc.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_cart_list.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_elevated_button.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_text_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartBloc = context.read<CartBloc>();
    final totalAmt = context.select<CartBloc, double>((value) {
      return value.state.totalAmount;
    });
    return Scaffold(
      appBar: AppBar(title: Text("Cart Page"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(17.0),
        child: Column(
          children: [
            Row(
              children: [
                BlocBuilder<CartBloc, CartState>(
                  builder: (context, state) {
                    final allSelected =
                        state.carts.isNotEmpty &&
                        state.carts.every((e) => e.isSelect);
                    return Transform.scale(
                      scale: 1.5,
                      child: Checkbox(
                        activeColor: Colors.blue,

                        value: allSelected,
                        onChanged: (value) {
                          cartBloc.add(SelectAllCartEvent(value ?? false));
                        },
                      ),
                    );
                  },
                ),
                MyTextTitle(
                  title: "Select ALL",
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ],
            ),
            BlocBuilder<CartBloc, CartState>(
              builder: (context, state) {
                if (state.cartStaus == CartStaus.loading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state.cartStaus == CartStaus.loaded) {
                  if (state.carts.isEmpty) {
                    return Center(child: Text("Carts is empty"));
                  }
                  return Expanded(
                    child: ListView.builder(
                      itemCount: state.carts.length,
                      itemBuilder: (context, index) {
                        final product = state.carts[index];
                        return Stack(
                          children: [
                            Dismissible(
                              key: ValueKey(product),
                              onDismissed: (direction) {
                                cartBloc.add(RemoveFrmCartEvent(product.id));
                              },
                              child: MyCartList(
                                cart: product,
                                title: product.product.title,
                                imgUrl: product.product.imgUrl,
                                qty: product.quantity,
                                price:
                                    "\$${product.product.price.toStringAsFixed(2)}",
                              ),
                            ),
                            Transform.scale(
                              scale: 1.5,
                              child: Checkbox(
                                activeColor: Colors.blue,

                                value: product.isSelect,
                                onChanged: (value) {
                                  cartBloc.add(ToggleCartEvent(product.id));
                                },
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  );
                }
                return SizedBox();
              },
            ),
          ],
        ),
      ),
      bottomSheet: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                MyTextTitle(
                  title: "Total Price:",
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700,
                ),
                SizedBox(width: 10),
                MyTextTitle(
                  title: "\$$totalAmt",
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700,
                ),
              ],
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: MyElevatedButton(onPressed: () {}, title: "Checkout"),
            ),
          ],
        ),
      ),
    );
  }
}
