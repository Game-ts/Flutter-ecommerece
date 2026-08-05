import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fake_store_app/features/home/presentation/widgets/header_section.dart';
import 'package:fake_store_app/features/home/presentation/widgets/category_section.dart';
import 'package:fake_store_app/features/home/presentation/widgets/product_grid.dart';
import 'package:fake_store_app/features/home/presentation/widgets/bottom_nav_bar.dart';
import 'package:fake_store_app/features/home/presentation/providers/product_provider.dart';
import 'package:fake_store_app/features/home/presentation/providers/search_provider.dart';
import 'package:fake_store_app/core/constants/app_colors.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _currentNavIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    ref.invalidate(allProductsProvider);
    ref.invalidate(categoriesProvider);
    ref.invalidate(filteredProductsProvider);
    // Wait a bit for data to refresh
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: AppColors.accentBlue,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: HeaderSection(
                searchController: _searchController,
                onChanged: (value) {
                  ref.read(searchQueryProvider.notifier).update(value);
                },
              ),
            ),
            const SliverToBoxAdapter(
              child: CategorySection(),
            ),
            const ProductGrid(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentNavIndex,
        onTap: (index) {
          setState(() {
            _currentNavIndex = index;
          });
        },
      ),
    );
  }
}
