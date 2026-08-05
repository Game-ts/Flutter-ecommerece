import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fake_store_app/features/home/data/models/product_model.dart';
import 'package:fake_store_app/features/home/data/repositories/product_repository.dart';

// Repository provider
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

// All products provider - FutureProvider that fetches all products
final allProductsProvider = FutureProvider<List<Product>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.fetchAllProducts();
});

// Categories provider
final categoriesProvider = FutureProvider<List<String>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.fetchCategories();
});

// Selected category notifier
class SelectedCategoryNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? category) {
    state = category;
  }
}

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, String?>(
  SelectedCategoryNotifier.new,
);

// Products by category provider
final productsByCategoryProvider =
    FutureProvider.family<List<Product>, String>((ref, category) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.fetchProductsByCategory(category);
});

// Filtered products provider - combines selected category with products
// When category is null, show all products. When category is selected, show filtered.
final filteredProductsProvider = FutureProvider<List<Product>>((ref) async {
  final selectedCategory = ref.watch(selectedCategoryProvider);
  final repository = ref.watch(productRepositoryProvider);

  if (selectedCategory == null) {
    return repository.fetchAllProducts();
  } else {
    return repository.fetchProductsByCategory(selectedCategory);
  }
});
