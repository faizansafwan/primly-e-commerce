import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_colors.dart';
import 'splash_components.dart';
import 'splash_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  final VoidCallback? onNavigateToLogin;

  const SplashScreen({super.key, this.onNavigateToLogin});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Start the animation sequence
    Future.microtask(() {
      ref.read(splashProvider.notifier).startAnimationSequence();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(splashProvider);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (state.loadProgress >= 1.0 && widget.onNavigateToLogin != null) {
        widget.onNavigateToLogin!();
      }
    });

    return Scaffold(
      backgroundColor: AppColors.backgroundOffWhite,
      body: Stack(
        children: [
          // Background elements
          // const DotGridBackground(),
          Positioned(
            top: -80,
            right: -100,
            child: BreathingCircle(
              size: 420,
              animationDelay: Duration.zero,
            ),
          ),
          Positioned(
            bottom: -60,
            left: -80,
            child: BreathingCircle(
              size: 280,
              animationDelay: const Duration(milliseconds: 1500),
            ),
          ),
          Positioned(
            top: 60,
            left: 40,
            child: BreathingCircle(
              size: 160,
              animationDelay: const Duration(milliseconds: 800),
              color: AppColors.brandGold,
            ),
          ),

          // Corner lines
          const CornerLines(),

          // Main content
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                AnimatedLogo(),
                AnimatedDivider(),
                AnimatedTagline(),
                AnimatedLoaderBar(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}