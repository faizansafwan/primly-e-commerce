import 'dart:async';
import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashState {
  final bool isLogoVisible;
  final bool isDividerVisible;
  final bool isTaglineVisible;
  final bool isLoaderVisible;
  final double loadProgress;

  const SplashState({
    this.isLogoVisible = false,
    this.isDividerVisible = false,
    this.isTaglineVisible = false,
    this.isLoaderVisible = false,
    this.loadProgress = 0.0,
  });

  SplashState copyWith({
    bool? isLogoVisible,
    bool? isDividerVisible,
    bool? isTaglineVisible,
    bool? isLoaderVisible,
    double? loadProgress,
  }) {
    return SplashState(
      isLogoVisible: isLogoVisible ?? this.isLogoVisible,
      isDividerVisible: isDividerVisible ?? this.isDividerVisible,
      isTaglineVisible: isTaglineVisible ?? this.isTaglineVisible,
      isLoaderVisible: isLoaderVisible ?? this.isLoaderVisible,
      loadProgress: loadProgress ?? this.loadProgress,
    );
  }
}

class SplashProvider extends StateNotifier<SplashState> {
  SplashProvider() : super(const SplashState());

  void startAnimationSequence() {
    // Logo pop-in
    Future.delayed(const Duration(milliseconds: 100), () {
      state = state.copyWith(isLogoVisible: true);
    });

    // Divider animation
    Future.delayed(const Duration(milliseconds: 550), () {
      state = state.copyWith(isDividerVisible: true);
    });

    // Tagline animation
    Future.delayed(const Duration(milliseconds: 700), () {
      state = state.copyWith(isTaglineVisible: true);
    });

    // Loader animation
    Future.delayed(const Duration(milliseconds: 900), () {
      state = state.copyWith(isLoaderVisible: true);
    });

    // Loader progress animation
    _animateLoader();
  }

  void _animateLoader() {
    const totalDuration = Duration(milliseconds: 2400);
    const steps = 60;
    final stepDuration = totalDuration.inMilliseconds / steps;

    Timer.periodic(Duration(milliseconds: stepDuration.toInt()), (timer) {
      final currentTicks = timer.tick;
      if (currentTicks >= steps) {
        timer.cancel();
        state = state.copyWith(loadProgress: 1.0);
        _onLoadComplete();
        return;
      }

      final progress = currentTicks / steps;
      // Ease-in-out curve simulation
      final easedProgress = _easeInOutCubic(progress);
      state = state.copyWith(loadProgress: easedProgress);
    });
  }

  double _easeInOutCubic(double t) {
    return t < 0.5 ? 4 * t * t * t : 1 - pow(-2 * t + 2, 3) / 2;
  }

  void _onLoadComplete() {
    // Just update the state to indicate loading is complete
    // The UI will handle the navigation
  }
}

final splashProvider = StateNotifierProvider<SplashProvider, SplashState>((ref) {
  return SplashProvider();
});