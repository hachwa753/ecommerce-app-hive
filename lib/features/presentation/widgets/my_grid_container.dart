import 'package:ecommerceapp/features/domain/model/product.dart';
import 'package:ecommerceapp/features/presentation/blocs/cart_bloc/cart_bloc.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_circle_icon.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_text_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyGridContainer extends StatelessWidget {
  final Product product;
  final String title;
  final String imgUrl;
  final String price;

  const MyGridContainer({
    super.key,
    required this.imgUrl,
    required this.price,
    required this.title,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final cartBloc = context.read<CartBloc>();
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey.shade200,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  fit: BoxFit.cover,
                  height: 100,
                  width: 100,
                  imgUrl,
                ),
              ),
            ),
            SizedBox(height: 10),
            MyTextTitle(
              title: title,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    MyTextTitle(
                      title: "\$$price",
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade600,
                    ),
                    SizedBox(width: 10),
                    MyTextTitle(
                      title: "\$300",
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade500,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ],
                ),
                BlocBuilder<CartBloc, CartState>(
                  builder: (context, state) {
                    final isInCart = state.carts.any(
                      (e) => e.product.id == product.id,
                    );
                    return MyCircleIcon(
                      icon: Icon(
                        isInCart ? Icons.check : Icons.add,
                        color: Colors.white,
                      ),
                      onTap:
                          isInCart
                              ? null
                              : () {
                                cartBloc.add(AddToCartEvent(product));
                              },
                      color:
                          isInCart
                              ? Colors.deepPurple.shade300
                              : Colors.deepPurple,
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        Positioned(
          top: 10,
          right: 10,
          child: MyCircleIcon(
            icon: Icon(Icons.favorite, color: Colors.pink),
            onTap: () {},
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
