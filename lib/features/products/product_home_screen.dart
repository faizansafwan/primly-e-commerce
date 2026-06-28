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
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          const ProductSearchBar(),
          const SizedBox(height: 20),

          // Product Grid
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
                      
                      int columns = constraints.maxWidth < 600 ? 2 : 3;
                      
                      double spacing = 16.0;
                      double totalSpacing = spacing * (columns - 1);
                      double availableWidth = constraints.maxWidth - totalSpacing;
                      double cardWidth = availableWidth / columns;

                      double cardHeight = 340; 

                      double calculatedAspectRatio = cardWidth / cardHeight;

                      if (calculatedAspectRatio < 0.5) {
                        calculatedAspectRatio = 0.5;
                      }

                      return GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          childAspectRatio: calculatedAspectRatio, 
                          crossAxisSpacing: spacing,
                          mainAxisSpacing: spacing,
                        ),
                        itemCount: state.filteredProducts.length,
                        
                        itemBuilder: (context, index) {
                          final product = state.filteredProducts[index];
                          return ProductCard(
                            product: product,
                            onTap: () {
                              Navigator.push(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (context, animation, secondaryAnimation) {
                                    return ProductDetailsScreen(product: product);
                                  },
                                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                    const begin = 0.85; // Slightly scaled down at start
                                    const end = 1.0;
                                    const curve = Curves.easeInOutQuart;

                                    var tween = Tween<double>(begin: begin, end: end).chain(
                                      CurveTween(curve: curve),
                                    );

                                    return FadeTransition(
                                      opacity: animation,
                                      child: ScaleTransition(
                                        scale: animation.drive(tween),
                                        child: child,
                                      ),
                                    );
                                  },
                                  transitionDuration: const Duration(milliseconds: 350),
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