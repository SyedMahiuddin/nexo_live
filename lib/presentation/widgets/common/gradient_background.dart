import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;
  final Gradient? gradient;
  final List<Color>? colors;

  const GradientBackground({
    super.key,
    required this.child,
    this.gradient,
    this.colors,
  });

  const GradientBackground.purple({
    super.key,
    required this.child,
  })  : gradient = AppColors.primaryGradient,
        colors = null;

  const GradientBackground.pink({
    super.key,
    required this.child,
  })  : gradient = AppColors.pinkGradient,
        colors = null;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient ??
            LinearGradient(
              colors: colors ??
                  [
                    AppColors.darkPrimary,
                    AppColors.darkSecondary,
                  ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
      ),
      child: child,
    );
  }
}