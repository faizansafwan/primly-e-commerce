import 'package:flutter/material.dart';

class SplashAnimations {
  SplashAnimations._();

  static const Duration popInDuration = Duration(milliseconds: 800);
  static const Duration fadeDuration = Duration(milliseconds: 700);
  static const Duration loadDuration = Duration(milliseconds: 2400);
  
  static const Curve popInCurve = Cubic(0.34, 1.56, 0.64, 1);
  static const Curve fadeCurve = Curves.easeOut;

  static const Duration loadDelay = Duration(milliseconds: 1000);
  static const Duration animationStagger = Duration(milliseconds: 150);
}