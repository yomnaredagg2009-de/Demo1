import 'package:demo/providers/auth_provider.dart';
import 'package:demo/providers/cart_provider.dart';
import 'package:demo/providers/product_provider.dart';
import 'package:demo/screens/login_page.dart';
import 'package:demo/screens/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        home: SignupPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
