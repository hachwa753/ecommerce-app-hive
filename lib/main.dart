import 'package:ecommerceapp/features/data/datasource/cart_datasource.dart';
import 'package:ecommerceapp/features/data/repo/cart_repo_impl.dart';
import 'package:ecommerceapp/features/domain/model/cart.dart';
import 'package:ecommerceapp/features/domain/model/product.dart';
import 'package:ecommerceapp/features/presentation/blocs/cart_bloc/cart_bloc.dart';
import 'package:ecommerceapp/features/presentation/cubits/nav_cubit.dart';
import 'package:ecommerceapp/features/presentation/screens/root_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(ProductAdapter());
  Hive.registerAdapter(CartAdapter());
  await Hive.openBox<Cart>('cartBox');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NavCubit()),
        BlocProvider(
          create:
              (context) =>
                  CartBloc(CartRepoImpl(CartDatasource()))
                    ..add(LoadCartsEvent()),
        ),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: RootScreen()),
    );
  }
}
