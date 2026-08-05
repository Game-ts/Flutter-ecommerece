import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fake_store_app/features/home/data/models/product_model.dart';
import 'package:fake_store_app/features/home/presentation/providers/product_provider.dart';

// Search query notifier
class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void update(String query) {
    state = query;
  }

  void clear() {
    state = '';
  }
}

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);

// Search results - filters from all products based on search query
// Searches by product title (case-insensitive)
final searchResultsProvider = Provider<AsyncValue<List<Product>>>((ref) {
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();
  final productsAsync = ref.watch(filteredProductsProvider);

  if (query.isEmpty) {
    return productsAsync;
  }

  return productsAsync.whenData((products) {
    return products
        .where((p) => p.title.toLowerCase().contains(query))
        .toList();
  });
});
