import 'package:ecommerceapp/core/static/product_list.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_cart_list.dart';
import 'package:flutter/material.dart';

class WishListPage extends StatelessWidget {
  const WishListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("WishList")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: ProductList.productsList.length,
              itemBuilder: (context, index) {
                final product = ProductList.productsList[index];
                return MyCartList(
                  title: product.title,
                  imgUrl: product.imgUrl,
                  price: product.imgUrl,
                  isWishList: false,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
