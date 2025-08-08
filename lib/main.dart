import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:provider/provider.dart';
import 'package:shop/providers/cart_provider.dart';
import 'package:shop/screens/home_screen.dart';

void main() {
  // Provider
  // runApp(
  //   ChangeNotifierProvider(
  //     create: (_) => CartProvider(),
  //     child: const MyApp(),
  //   )
  // );

  // Riverpod
  runApp(
    ProviderScope(child: MyApp())
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
    );
  }
}
