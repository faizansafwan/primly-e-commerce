import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../home_provider.dart';

class HomeTab extends ConsumerWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(homeProvider.notifier);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Featured Products',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: AppColors.brandGreen,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Discover the latest polished trends',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.brandGreen.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                return _buildProductCard(context, index, notifier);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, int index, HomeProvider notifier) {
    final products = [
      {'name': 'Classic Watch', 'price': '\$249.00', 'color': Colors.blue.shade100},
      {'name': 'Leather Bag', 'price': '\$189.00', 'color': Colors.brown.shade100},
      {'name': 'Sunglasses', 'price': '\$99.00', 'color': Colors.black.withValues(alpha: 0.1)},
      {'name': 'Gold Necklace', 'price': '\$499.00', 'color': AppColors.brandGold.withValues(alpha: 0.2)},
      {'name': 'Wallet Set', 'price': '\$79.00', 'color': Colors.grey.shade200},
      {'name': 'Perfume', 'price': '\$129.00', 'color': Colors.pink.shade100},
    ];

    final product = products[index % products.length];

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: AppColors.brandGreen.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: product['color'] as Color,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Center(
                child: Icon(
                  Icons.shopping_bag_outlined,
                  size: 50,
                  color: AppColors.brandGreen.withValues(alpha: 0.3),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    product['name'] as String,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.brandGreen,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        product['price'] as String,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.brandGreen,
                        ),
                      ),
                      // IconButton(
                      //   icon: const Icon(Icons.add_shopping_cart_outlined, size: 20),
                      //   color: AppColors.brandGold,
                      //   onPressed: () {
                      //     notifier.addToCart();
                      //     ScaffoldMessenger.of(context).showSnackBar(
                      //       const SnackBar(
                      //         content: Text('Item added to cart!'),
                      //         backgroundColor: AppColors.brandGreen,
                      //         behavior: SnackBarBehavior.floating,
                      //         width: 200,
                      //       ),
                      //     );
                      //   },
                      // ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}