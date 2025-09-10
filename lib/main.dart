import 'package:e_commerce_app/feature/splash/splash.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'feature/home_screen/home_page.dart';
import 'feature/home_screen/methods/cart_providers.dart';
import 'feature/home_screen/methods/functions.dart';
import 'feature/login/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cartProvider = CartProvider();
  await cartProvider.loadCartFromPrefs();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider.value(value: cartProvider),
      ],

      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'online shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home:  SplashScreen()
    );
  }
}

