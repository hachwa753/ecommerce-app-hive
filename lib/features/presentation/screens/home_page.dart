import 'package:ecommerceapp/core/static/cat_list.dart';
import 'package:ecommerceapp/core/static/product_list.dart';
import 'package:ecommerceapp/features/presentation/extensions/extension.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_grid_container.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_list_container.dart';
import 'package:ecommerceapp/features/presentation/widgets/my_text_title.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ecommerce app"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyTextTitle(
              title: "Categories",
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 15),
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: CatList.catList.length,
                itemBuilder: (context, index) {
                  final category = CatList.catList[index];
                  return MyListContainer(
                    title: category.catName.capitalize(),
                    onTap: () {},
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyTextTitle(
                  title: "All Products",
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                MyTextTitle(
                  title: "See all",
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade600,
                ),
              ],
            ),
            SizedBox(height: 15),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisExtent: 250,
                ),

                itemCount:
                    ProductList.productsList.length > 6
                        ? 6
                        : ProductList.productsList.length,
                itemBuilder: (context, index) {
                  final product = ProductList.productsList[index];
                  return MyGridContainer(
                    imgUrl: product.imgUrl,
                    price: product.price.toStringAsFixed(1),
                    title: product.title,
                    product: product,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
