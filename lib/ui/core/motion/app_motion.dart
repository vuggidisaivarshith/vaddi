import 'package:flutter/material.dart';

/// Motion design tokens for Vaddi Pro, respecting Android reduced-motion
/// accessibility settings ([MediaQuery.disableAnimationsOf]).
class AppMotion {
  AppMotion._();

  static const Duration buttonFeedback = Duration(milliseconds: 120);
  static const Duration dialog = Duration(milliseconds: 200);
  static const Duration navigation = Duration(milliseconds: 220);
  static const Duration cardTransition = Duration(milliseconds: 260);
  static const Duration successConfirmation = Duration(milliseconds: 350);
  static const Duration chartAnimation = Duration(milliseconds: 500);

  static const Curve standardCurve = Curves.easeOutCubic;
  static const Curve emphasizedCurve = Curves.easeInOutCubic;

  /// Returns [duration], or [Duration.zero] if the user has enabled
  /// reduced motion in system accessibility settings.
  static Duration resolve(BuildContext context, Duration duration) {
    return MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
  }
}
