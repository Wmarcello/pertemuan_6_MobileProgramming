import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/common/theme.dart';
import 'package:flutter_application_1/models/cart.dart';
import 'package:flutter_application_1/models/catalog.dart';
import 'package:flutter_application_1/screens/cart.dart';
import 'package:flutter_application_1/screens/catalog.dart';
import 'package:flutter_application_1/screens/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final cartModel = CartModel();
  await cartModel.loadFromPrefs(); // load cart dari SharedPreferences

  runApp(MyApp(cartModel: cartModel));
}

class MyApp extends StatelessWidget {
  final CartModel cartModel;
  const MyApp({super.key, required this.cartModel});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (context) => CatalogModel()),
        ChangeNotifierProvider<CartModel>.value(value: cartModel),
      ],
      child: MaterialApp.router(
        title: 'Provider Demo',
        theme: appTheme,
        routerConfig: _router,
      ),
    );
  }
}

final _router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const MyLogin(),
    ),
    GoRoute(
      path: '/catalog',
      builder: (context, state) => const MyCatalog(),
      routes: [
        GoRoute(
          path: 'cart',
          builder: (context, state) => const MyCart(),
        ),
      ],
    ),
  ],
);
