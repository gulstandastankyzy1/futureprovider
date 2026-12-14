import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final quoteFutureProvider = FutureProvider<String>((ref) async {
  await Future<void>.delayed(const Duration(seconds: 1));
  return 'Маленькие шаги каждый день дают большой результат.';
});

void main() {
  runApp(
    const ProviderScope(
      child: MaterialApp(home: FutureProviderScreen()),
    ),
  );
}

class FutureProviderScreen extends ConsumerWidget {
  const FutureProviderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quoteAsync = ref.watch(quoteFutureProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('18.6 FutureProvider'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(quoteFutureProvider),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: quoteAsync.when(
            loading: () => const CircularProgressIndicator(),
            error: (err, _) => Text('Ошибка: $err'),
            data: (quote) => Text(
              quote,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}