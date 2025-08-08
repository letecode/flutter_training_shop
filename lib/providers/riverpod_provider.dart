import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop/models/product.dart';

// state
class CartNotifier extends StateNotifier<AsyncValue<List<Product>>> {
  CartNotifier(): super(AsyncLoading());

  // double get totalPrice => state.fold(0, (sum, item) => sum + item.price);

  void add(Product product) {
    state = AsyncData([...?state.value, product]);
  }

  void remove(Product product) {
    state = state.whenData((cb) => cb.where((p) => p != product).toList());
  }

  void clear() {
    state = AsyncData([]);
  }
}

// provider
final cartProvider = StateNotifierProvider<CartNotifier, AsyncValue<List<Product>>>(
    (ref) => CartNotifier()
);
