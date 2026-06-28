import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../home_provider.dart';

class CartItemCard extends ConsumerWidget {
  final CartItem item;
  final HomeProvider notifier;

  const CartItemCard({
    super.key,
    required this.item,
    required this.notifier,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.brandGreen.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 80,
                height: 80,
                child: Image.network(
                  item.product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.brandGreen.withValues(alpha: 0.05),
                    child: const Icon(Icons.image_not_supported_outlined),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),

            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.brandGreen,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),

                  // Variations (Size / Color)
                  Wrap(
                    spacing: 8,
                    children: [
                      if (item.selectedSize.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.brandGreen.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Size: ${item.selectedSize}',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.brandGreen.withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                      if (item.selectedColor.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.brandGreen.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Color: ${item.selectedColor}',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.brandGreen.withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Price, Quantity & Remove
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // ✅ PROFESSIONAL UI: Show calculation for multiple items
                      // e.g., "$230 x 2" instead of just "$460"
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: '\$${item.product.price.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.brandGreen,
                              ),
                            ),
                            if (item.quantity > 1) ...[
                              const TextSpan(
                                text: ' x ',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey,
                                ),
                              ),
                              TextSpan(
                                text: '${item.quantity}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      
                      Row(
                        children: [
                          // Quantity Controls (Minus)
                          _buildQuantityButton(
                            icon: Icons.remove_rounded,
                            onTap: () {
                              if (item.quantity > 1) {
                                notifier.updateCartItemQuantity(item, item.quantity - 1);
                              } else {
                                notifier.removeFromCart(item);
                              }
                            },
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${item.quantity}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.brandGreen,
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Quantity Controls (Plus)
                          _buildQuantityButton(
                            icon: Icons.add_rounded,
                            onTap: () {
                              if (item.quantity < 99) {
                                notifier.updateCartItemQuantity(item, item.quantity + 1);
                              }
                            },
                          ),
                          const SizedBox(width: 12),
                          // Remove Button
                          IconButton(
                            icon: const Icon(Icons.close_rounded, color: Colors.grey),
                            onPressed: () => notifier.removeFromCart(item),
                            splashRadius: 20,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.brandGreen.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.brandGreen.withValues(alpha: 0.1),
            ),
          ),
          child: Icon(icon, size: 16, color: AppColors.brandGreen),
        ),
      ),
    );
  }
}