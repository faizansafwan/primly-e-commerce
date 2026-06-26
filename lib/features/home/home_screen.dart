import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_colors.dart';
import 'home_provider.dart'; 
import 'widgets/bottom_nav_bar.dart';
import 'widgets/cart_tab.dart';
import 'widgets/profile_tab.dart';
import '../products/product_home_screen.dart'; 

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundOffWhite,
      body: Stack(
        children: [
          // Tab Content
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 110), // Space for nav bar
              child: _buildCurrentTab(state.currentTab),
            ),
          ),
          
          // Bottom Navigation Bar (Floating)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: const PrimlyBottomNavBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentTab(HomeTab tab) {
    switch (tab) {
      case HomeTab.home:
        return const ProductHomeTab(); 
      case HomeTab.cart:
        return const CartTab();
      case HomeTab.profile:
        return const ProfileTab();
      default:
        return const SizedBox.shrink();
    }
  }
}