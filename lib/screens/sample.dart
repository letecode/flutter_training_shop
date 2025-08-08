import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop/providers/riverpod_provider.dart';

class Sample extends ConsumerStatefulWidget {
  const Sample({super.key});

  @override
  ConsumerState<Sample> createState() => _SampleState();
}

class _SampleState extends ConsumerState<Sample> {
  @override
  Widget build(BuildContext context) {

    final cart = ref.watch(cartProvider);
    return const Placeholder();
  }
}
