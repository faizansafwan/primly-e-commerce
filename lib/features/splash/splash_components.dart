import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../theme/app_colors.dart';
import '../../utils/animations.dart';
import 'splash_provider.dart';

class DotGridBackground extends StatelessWidget {
  const DotGridBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: DotGridPainter(),
      size: Size.infinite,
    );
  }
}

class DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.brandGreen.withValues(alpha: 0.08) 
      ..style = PaintingStyle.fill;

    const dotSize = 1.0;
    const spacing = 28.0;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), dotSize, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class BreathingCircle extends StatelessWidget {
  final double size;
  final Duration animationDelay;
  final Color color;

  const BreathingCircle({
    super.key,
    required this.size,
    required this.animationDelay,
    this.color = AppColors.brandGreen,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 1.0, end: 1.04),
      duration: const Duration(seconds: 4),
      curve: Curves.easeInOut,
      builder: (context, scale, child) {
        return Transform.scale(
          scale: scale,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.04),
            ),
          ),
        );
      },
    );
  }
}

class AnimatedLogo extends ConsumerWidget {
  const AnimatedLogo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(splashProvider);

    return AnimatedScale(
      scale: state.isLogoVisible ? 1.0 : 0.72,
      duration: SplashAnimations.popInDuration,
      curve: SplashAnimations.popInCurve,
      child: AnimatedOpacity(
        opacity: state.isLogoVisible ? 1.0 : 0.0,
        duration: SplashAnimations.popInDuration,
        child: Container(
          width: 140,
          height: 140,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: AppColors.brandGreen.withValues(alpha: 0.13), 
                blurRadius: 32,
                offset: const Offset(0, 12),
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.07),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Image.asset(
              'assets/images/primly_logo.png', // Replace with your actual logo asset
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}

class AnimatedDivider extends ConsumerWidget {
  const AnimatedDivider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(splashProvider);

    return AnimatedOpacity(
      opacity: state.isDividerVisible ? 1.0 : 0.0,
      duration: SplashAnimations.fadeDuration,
      curve: SplashAnimations.fadeCurve,
      child: AnimatedSlide(
        offset: state.isDividerVisible ? Offset.zero : const Offset(0, 0.1),
        duration: SplashAnimations.fadeDuration,
        curve: SplashAnimations.fadeCurve,
        child: Padding(
          padding: const EdgeInsets.only(top: 28),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                        AppColors.brandGreen.withValues(alpha: 0.2),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 5,
                height: 5,
                decoration: const BoxDecoration(
                  color: AppColors.brandGold,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 40,
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.brandGreen.withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnimatedTagline extends ConsumerWidget {
  const AnimatedTagline({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(splashProvider);

    return AnimatedOpacity(
      opacity: state.isTaglineVisible ? 1.0 : 0.0,
      duration: SplashAnimations.fadeDuration,
      curve: SplashAnimations.fadeCurve,
      child: AnimatedSlide(
        offset: state.isTaglineVisible ? Offset.zero : const Offset(0, 0.1),
        duration: SplashAnimations.fadeDuration,
        curve: SplashAnimations.fadeCurve,
        child: Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Text(
            'Polished shopping, primed for you',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              letterSpacing: 3.5,
              color: AppColors.brandGreen.withValues(alpha: 0.8),
            ),
          ),
        ),
      ),
    );
  }
}

class AnimatedLoaderBar extends ConsumerWidget {
  const AnimatedLoaderBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(splashProvider);

    return AnimatedOpacity(
      opacity: state.isLoaderVisible ? 1.0 : 0.0,
      duration: SplashAnimations.fadeDuration,
      curve: SplashAnimations.fadeCurve,
      child: Padding(
        padding: const EdgeInsets.only(top: 56),
        child: Container(
          width: 120,
          height: 2,
          decoration: BoxDecoration(
            color: AppColors.brandGreen.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(2),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: state.loadProgress,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.brandGreen, AppColors.brandGold],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CornerLines extends StatelessWidget {
  const CornerLines({super.key});

  @override
  Widget build(BuildContext context) {
    const lineColor = AppColors.brandGreen;
    const lineOpacity = 0.18;
    const lineWidth = 1.5;
    const lineSize = 36.0;
    const margin = 24.0;

    return Stack(
      children: [
        // Top Left
        Positioned(
          top: margin,
          left: margin,
          child: SizedBox(
            width: lineSize,
            height: lineSize,
            child: CustomPaint(
              painter: CornerLinePainter(
                position: CornerPosition.topLeft,
                color: lineColor.withValues(alpha: lineOpacity),
                width: lineWidth,
              ),
            ),
          ),
        ),
        // Top Right
        Positioned(
          top: margin,
          right: margin,
          child: SizedBox(
            width: lineSize,
            height: lineSize,
            child: CustomPaint(
              painter: CornerLinePainter(
                position: CornerPosition.topRight,
                color: lineColor.withValues(alpha: lineOpacity), 
                width: lineWidth,
              ),
            ),
          ),
        ),
        // Bottom Left
        Positioned(
          bottom: margin,
          left: margin,
          child: SizedBox(
            width: lineSize,
            height: lineSize,
            child: CustomPaint(
              painter: CornerLinePainter(
                position: CornerPosition.bottomLeft,
                color: lineColor.withValues(alpha: lineOpacity),
                width: lineWidth,
              ),
            ),
          ),
        ),
        // Bottom Right
        Positioned(
          bottom: margin,
          right: margin,
          child: SizedBox(
            width: lineSize,
            height: lineSize,
            child: CustomPaint(
              painter: CornerLinePainter(
                position: CornerPosition.bottomRight,
                color: lineColor.withValues(alpha: lineOpacity),
                width: lineWidth,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

enum CornerPosition { topLeft, topRight, bottomLeft, bottomRight }

class CornerLinePainter extends CustomPainter {
  final CornerPosition position;
  final Color color;
  final double width;

  CornerLinePainter({
    required this.position,
    required this.color,
    required this.width,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..style = PaintingStyle.stroke;

    final path = Path();
    final radius = 4.0;

    switch (position) {
      case CornerPosition.topLeft:
        path.moveTo(0, size.height);
        path.lineTo(0, radius);
        path.arcToPoint(
          Offset(radius, 0),
          radius: Radius.circular(radius),
          clockwise: true,
        );
        path.lineTo(size.width, 0);
        break;
      case CornerPosition.topRight:
        path.moveTo(size.width, size.height);
        path.lineTo(size.width, radius);
        path.arcToPoint(
          Offset(size.width - radius, 0),
          radius: Radius.circular(radius),
          clockwise: false,
        );
        path.lineTo(0, 0);
        break;
      case CornerPosition.bottomLeft:
        path.moveTo(0, 0);
        path.lineTo(0, size.height - radius);
        path.arcToPoint(
          Offset(radius, size.height),
          radius: Radius.circular(radius),
          clockwise: false,
        );
        path.lineTo(size.width, size.height);
        break;
      case CornerPosition.bottomRight:
        path.moveTo(size.width, 0);
        path.lineTo(size.width, size.height - radius);
        path.arcToPoint(
          Offset(size.width - radius, size.height),
          radius: Radius.circular(radius),
          clockwise: true,
        );
        path.lineTo(0, size.height);
        break;
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}