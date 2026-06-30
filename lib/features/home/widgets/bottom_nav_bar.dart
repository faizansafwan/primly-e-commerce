import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../theme/app_colors.dart';
import '../home_provider.dart';

class PrimlyBottomNavBar extends ConsumerWidget {
  const PrimlyBottomNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeProvider);
    final notifier = ref.read(homeProvider.notifier);

    return Container(
      height: 90,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.brandGreen.withValues(alpha: 0.08),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Tab 1 - Home 
          _buildNavItem(
            context,
            icon: Icons.home_rounded,
            label: 'Home',
            tab: HomeTab.home,
            currentTab: state.currentTab,
            isCenter: true,
            onTap: () => notifier.changeTab(HomeTab.home),
          ),

          // Tab 2 - Cart 
          _buildNavItem(
            context,
            icon: Icons.shopping_bag_outlined,
            label: 'Cart',
            tab: HomeTab.cart,
            currentTab: state.currentTab,
            badgeCount: state.cartItemCount,
            onTap: () => notifier.changeTab(HomeTab.cart),
          ),

          // Tab 3 - Order 
          _buildNavItem(
            context,
            icon: Icons.receipt_long_outlined,
            label: 'Orders',
            tab: HomeTab.orders, 
            currentTab: state.currentTab,
            onTap: () => notifier.changeTab(HomeTab.orders),
          ),

          // Tab 4 - Profile
          _buildNavItem(
            context,
            icon: Icons.person_outline_rounded,
            label: 'Profile',
            tab: HomeTab.profile,
            currentTab: state.currentTab,
            onTap: () => notifier.changeTab(HomeTab.profile),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required HomeTab tab,
    required HomeTab currentTab,
    required VoidCallback onTap,
    bool isCenter = false,
    int badgeCount = 0,
  }) {
    final bool isSelected = currentTab == tab;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: isSelected
            ? BoxDecoration(
                color: AppColors.brandGreen.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              )
            : null,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon with glow effect for selected state
                Container(
                  width: 44,
                  height: 44,
                  decoration: isSelected && isCenter
                      ? BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              AppColors.brandGold.withValues(alpha: 0.3),
                              Colors.transparent,
                            ],
                          ),
                        )
                      : null,
                  child: Icon(
                    icon,
                    size: 26,
                    color: isSelected ? AppColors.brandGreen : Colors.grey.shade400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? AppColors.brandGreen : Colors.grey.shade400,
                  ),
                ),
              ],
            ),
            
            // Badge for Cart
            if (badgeCount > 0)
              Positioned(
                top: -4,
                right: -6,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.redAccent,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Text(
                    badgeCount > 99 ? '99+' : '$badgeCount',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}