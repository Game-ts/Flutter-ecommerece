import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fake_store_app/core/constants/app_colors.dart';
import 'package:fake_store_app/features/home/presentation/providers/product_provider.dart';
import 'package:fake_store_app/features/home/presentation/widgets/shimmer_loading.dart';
import 'package:google_fonts/google_fonts.dart';

class CategorySection extends ConsumerWidget {
  const CategorySection({super.key});

  IconData _getIconForCategory(String category) {
    switch (category.toLowerCase()) {
      case 'electronics':
        return Icons.devices_other;
      case 'jewelery':
        return Icons.diamond_outlined;
      case "men's clothing":
        return Icons.checkroom;
      case "women's clothing":
        return Icons.dry_cleaning;
      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Text(
            'BROWSE CATEGORIES',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDark,
              letterSpacing: 1.5,
            ),
          ),
        ),
        categoriesAsync.when(
          data: (categories) => SizedBox(
            height: 90,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return GestureDetector(
                  onTap: () {
                    if (isSelected) {
                      // Deselect: show all products
                      ref
                          .read(selectedCategoryProvider.notifier)
                          .select(null);
                    } else {
                      ref
                          .read(selectedCategoryProvider.notifier)
                          .select(category);
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 85,
                    height: 85,
                    decoration: BoxDecoration(
                      color:
                          isSelected ? AppColors.accentBlue : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: isSelected
                          ? null
                          : Border.all(color: AppColors.divider),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _getIconForCategory(category),
                          color: isSelected
                              ? Colors.white
                              : AppColors.accentBlue,
                          size: 28,
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Text(
                            _formatCategoryName(category),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.primaryDark,
                              fontWeight: isSelected
                                  ? FontWeight.w500
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          loading: () => const ShimmerCategoryRow(),
          error: (error, stack) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Failed to load categories',
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatCategoryName(String category) {
    // Capitalize first letter of each word
    return category
        .split(' ')
        .map((word) =>
            word.isNotEmpty ? '${word[0].toUpperCase()}${word.substring(1)}' : '')
        .join(' ');
  }
}
