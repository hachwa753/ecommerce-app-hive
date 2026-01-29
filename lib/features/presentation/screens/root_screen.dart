import 'package:ecommerceapp/features/presentation/blocs/cart_bloc/cart_bloc.dart';
import 'package:ecommerceapp/features/presentation/cubits/nav_cubit.dart';
import 'package:ecommerceapp/features/presentation/cubits/nav_state.dart';
import 'package:ecommerceapp/features/presentation/screens/cart_page.dart';
import 'package:ecommerceapp/features/presentation/screens/home_page.dart';
import 'package:ecommerceapp/features/presentation/screens/wish_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavCubit, NavState>(
      builder: (context, state) {
        List pages = [
          HomePage(),
          CartPage(),
          WishListPage(),
          Center(child: Text("Profile page")),
        ];
        final navcubit = context.read<NavCubit>();
        return Scaffold(
          bottomNavigationBar: NavigationBar(
            destinations: [
              NavigationDestination(
                icon: Icon(
                  state.selectedIndex == 0 ? Icons.home : Icons.home_outlined,
                ),
                label: "Home",
              ),
              NavigationDestination(
                icon: Badge(
                  label: BlocBuilder<CartBloc, CartState>(
                    builder: (context, state) {
                      if (state.cartStaus == CartStaus.loaded) {
                        final cartCount = state.carts.length;
                        return Text(
                          cartCount > 1 ? state.carts.length.toString() : "",
                        );
                      }
                      return SizedBox();
                    },
                  ),
                  isLabelVisible: state.selectedIndex == 1 ? false : true,
                  backgroundColor: Colors.deepPurpleAccent,
                  padding: EdgeInsets.all(2),
                  child: Icon(
                    state.selectedIndex == 1
                        ? Icons.shopping_cart
                        : Icons.shopping_cart_outlined,
                  ),
                ),
                label: "Cart",
              ),
              NavigationDestination(
                icon: Icon(
                  state.selectedIndex == 2
                      ? Icons.favorite
                      : Icons.favorite_outline,
                ),
                label: "Wishlist",
              ),
              NavigationDestination(
                icon: Icon(
                  state.selectedIndex == 3
                      ? Icons.person
                      : Icons.person_outline,
                ),
                label: "Profile",
              ),
            ],
            selectedIndex: state.selectedIndex,
            backgroundColor: Colors.transparent,
            indicatorColor: Colors.transparent,
            onDestinationSelected: (value) {
              navcubit.selectedIndex(value);
            },
          ),
          body: pages[state.selectedIndex],
        );
      },
    );
  }
}
