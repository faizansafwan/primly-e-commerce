import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import './product_provider.dart';
import './widgets/product_card.dart';
import './widgets/product_search_bar.dart';
import 'product_details_screen.dart';

class ProductHomeTab extends ConsumerWidget {
  const ProductHomeTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(productProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Text(
            'Discover',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.brandGreen,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Curated just for you',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.brandGreen.withValues(alpha: 0.6),
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 20),

          // Search & Filter
          const ProductSearchBar(),
          const SizedBox(height: 20),

          // Product Grid with Responsive Height
          Expanded(
            child: state.filteredProducts.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 64,
                          color: AppColors.brandGreen.withValues(alpha: 0.2),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No products found',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.brandGreen.withValues(alpha: 0.6),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Try adjusting your search or filters.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.brandGreen.withValues(alpha: 0.4),
                          ),
                        ),
                      ],
                    ),
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      // ✅ Mobile (< 600px width) = 0.75, Desktop = 0.85
                      final double aspectRatio = constraints.maxWidth < 600 ? 0.75 : 0.85;
                      
                      return GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: aspectRatio,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: state.filteredProducts.length,
                        itemBuilder: (context, index) {
                          final product = state.filteredProducts[index];
                          return ProductCard(
                            product: product,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProductDetailsScreen(product: product),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}