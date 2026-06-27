import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../home/home_provider.dart';
import './models/product_model.dart';

class ProductDetailsScreen extends ConsumerWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeProvider);
    final homeNotifier = ref.read(homeProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.backgroundOffWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.brandGreen),
          onPressed: () {
            homeNotifier.resetProductSelection();
            Navigator.pop(context);
          },
        ),
        title: Text(
          product.name,
          style: const TextStyle(
            color: AppColors.brandGreen,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              height: 300,
              width: double.infinity,
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.brandGreen.withValues(alpha: 0.1),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: AppColors.brandGreen.withValues(alpha: 0.05),
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: AppColors.brandGreen.withValues(alpha: 0.05),
                      child: const Icon(Icons.image_not_supported_outlined, size: 50),
                    );
                  },
                ),
              ),
            ),

            // Product Info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          product.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: AppColors.brandGreen,
                          ),
                        ),
                      ),
                      Text(
                        product.formattedPrice,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.brandGold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Rating & Category
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        '${product.rating} (${product.reviewCount} reviews)',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.brandGreen.withValues(alpha: 0.6),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.brandGreen.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          product.category,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.brandGreen.withValues(alpha: 0.6),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.brandGreen,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: AppColors.brandGreen.withValues(alpha: 0.7),
                    ),
                  ),
                  
                  // 
                  if (product.hasSizes) ...[
                    const SizedBox(height: 24),
                    const Text(
                      'Available Sizes',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.brandGreen,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: product.sizes.map((sizeMap) {
                        final String sizeLabel = sizeMap['label'];
                        final bool isSelected = homeState.selectedSize == sizeLabel;
                        return GestureDetector(
                          onTap: () => homeNotifier.selectSize(sizeLabel),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              // 
                              color: isSelected ? AppColors.brandGreenLight : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              // border: Border.all(
                              //   color: isSelected 
                              //       ? AppColors.brandGreen 
                              //       : AppColors.brandGreen.withValues(alpha: 0.2),
                              // ),
                            ),
                            child: Text(
                              sizeLabel,
                              style: TextStyle(
                                
                                color: isSelected ? AppColors.brandGreen : AppColors.brandGreen,
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],

                  
                  if (product.hasColors) ...[
                    const SizedBox(height: 24),
                    const Text(
                      'Available Colors',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.brandGreen,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 12,
                      children: product.colors.map((colorMap) {
                        final String colorLabel = colorMap['label'];
                        final String colorHex = colorMap['hex'];
                        final bool isSelected = homeState.selectedColor == colorLabel;
                        
                        final Color colorValue = Color(
                          int.parse(colorHex.substring(1), radix: 16) + 0xFF000000
                        );

                        return GestureDetector(
                          onTap: () => homeNotifier.selectColor(colorLabel),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                                                            color: isSelected ? AppColors.brandGreenLight : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              // border: Border.all(
                              //   color: isSelected 
                              //       ? AppColors.brandGreen 
                              //       : AppColors.brandGreen.withValues(alpha: 0.2),
                              // ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: colorValue,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.grey.withValues(alpha: 0.3),
                                      width: 1,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  colorLabel,
                                  style: TextStyle(
                                    color: isSelected ? AppColors.brandGreen : AppColors.brandGreen,
                                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],

                  const SizedBox(height: 24),

                  // Quantity Selector
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Quantity',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.brandGreen,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.brandGreen.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_rounded, color: AppColors.brandGreen),
                              onPressed: homeNotifier.decrementQuantity,
                              splashRadius: 20,
                            ),
                            SizedBox(
                              width: 40,
                              child: Center(
                                child: Text(
                                  '${homeState.quantity}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.brandGreen,
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_rounded, color: AppColors.brandGreen),
                              onPressed: homeNotifier.incrementQuantity,
                              splashRadius: 20,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Add to Cart Button
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        homeNotifier.addToCart();
                        
                        String selection = '';
                        if (product.hasSizes) selection += ' (${homeState.selectedSize})';
                        if (product.hasColors) selection += ' (${homeState.selectedColor})';
                        
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${homeState.quantity} x ${product.name}$selection added to cart!'
                            ),
                            backgroundColor: AppColors.brandGreen,
                            behavior: SnackBarBehavior.floating,
                            width: 350,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.brandGreen,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.add_shopping_cart_rounded),
                          const SizedBox(width: 12),
                          const Text(
                            'Add to Cart',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}