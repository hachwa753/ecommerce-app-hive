import 'package:ecommerceapp/features/domain/model/cart.dart';
import 'package:ecommerceapp/features/presentation/blocs/cart_bloc/cart_bloc.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_circle_icon.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_text_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyCartList extends StatelessWidget {
  final Cart? cart;
  final String title;
  final String price;
  final String imgUrl;
  final bool? isWishList;
  final int? qty;
  const MyCartList({
    super.key,
    required this.title,
    required this.imgUrl,
    this.cart,
    this.qty,
    required this.price,
    this.isWishList,
  });

  @override
  Widget build(BuildContext context) {
    final cartBloc = context.read<CartBloc>();
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            fit: BoxFit.cover,
            width: 60,
            height: 60,
            imgUrl,
          ),
        ),
        title: MyTextTitle(
          title: title,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        subtitle: MyTextTitle(
          title: price,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade600,
        ),
        trailing:
            isWishList != false
                ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        MyCircleIcon(
                          icon: Icon(Icons.remove, color: Colors.white),
                          onTap: () {
                            cartBloc.add(DecrementQtyEvent(cart!.id));
                          },
                          color: Colors.deepPurple,
                        ),
                        SizedBox(
                          width: 40,
                          child: Center(
                            child: MyTextTitle(
                              title: qty.toString(),
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        MyCircleIcon(
                          icon: Icon(Icons.add, color: Colors.white),
                          onTap: () {
                            cartBloc.add(IncrementQtyEvent(cart!.id));
                          },
                          color: Colors.deepPurple,
                        ),
                      ],
                    ),
                  ],
                )
                : SizedBox(),
      ),
    );
  }
}
