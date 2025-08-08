import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart';
import 'package:shop/models/product.dart';
import 'package:shop/providers/cart_provider.dart';
import 'package:shop/providers/riverpod_provider.dart';
import 'package:shop/screens/cart_screen.dart';
import 'package:shop/widgets/product_item_widget.dart';

class HomeScreen extends ConsumerWidget {
  HomeScreen({super.key});

  final List<Product> products = [
    Product(id: 1, name: "Chaussure", price: 20),
    Product(id: 2, name: "Chemise", price: 10),
    Product(id: 3, name: "iPhone", price: 150),
    Product(id: 4, name: "Macbook", price: 450),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // final cart = Provider.of<CartProvider>(context);
    final cart = ref.watch(cartProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("Ma Boutique"),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => CartScreen())
                  );
                },
              ),
              cart.when(
                data : (products) => Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(products.length.toString(), style: TextStyle(color: Colors.white),),
                  ),
                ),
                loading: () => Center(child: CircularProgressIndicator(),),
                error: (e, _) => Center(child: Text(e.toString()),)
              )
            ],
          )
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (ctx, index) {
          return ProductItemWidget(product: products[index]);
        },
      ),
    );
  }
}
