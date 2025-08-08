import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart';
import 'package:shop/providers/cart_provider.dart';
import 'package:shop/providers/riverpod_provider.dart';
import 'package:shop/widgets/cart_item_widget.dart';


class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // final cart = Provider.of<CartProvider>(context);
    final cart = ref.watch(cartProvider);
    final cartNotifier = ref.read(cartProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text("Panier"),),
      body: cart.when(
         data: (products) => Column(
          children: [
            Expanded(
              child: ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (ctx, index) {
                    return CartItemWidget(product: products[index]);
                  }
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Text("Total : ${products.fold(0, (sum, item) => sum + item.price)}\$"),
            )
          ],
        ),
        loading: () => Center(child: CircularProgressIndicator(),),
        error: (e, _) => Center(child: Text(e.toString()),)
      ),
    );
  }
}
