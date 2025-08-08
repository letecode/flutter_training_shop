import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart';
import 'package:shop/models/product.dart';
import 'package:shop/providers/cart_provider.dart';
import 'package:shop/providers/riverpod_provider.dart';

class ProductItemWidget extends ConsumerWidget {
  final Product product;
  const ProductItemWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final cart = Provider.of<CartProvider>(context);
    final cartNotifier = ref.read(cartProvider.notifier);

    return ListTile(
      title: Text(product.name),
      subtitle: Text("${product.price}\$"),
      trailing: IconButton(
        icon: Icon(Icons.add_shopping_cart_outlined),
        onPressed: () {
          cartNotifier.add(product);
        },
      ),
    );
  }
}
