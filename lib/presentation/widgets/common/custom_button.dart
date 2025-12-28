import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

enum ButtonType { primary, secondary, outlined, text }
enum ButtonSize { small, medium, large }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final ButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final Widget? icon;
  final Gradient? gradient;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.primary,
    this.size = ButtonSize.medium,
    this.isLoading = false,
    this.isFullWidth = true,
    this.icon,
    this.gradient,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final height = _getHeight();
    final fontSize = _getFontSize();
    final padding = _getPadding();

    Widget buttonChild = isLoading
        ? SizedBox(
      height: 20,
      width: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(
          textColor ?? AppColors.white,
        ),
      ),
    )
        : Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          icon!,
          const SizedBox(width: AppDimensions.sm),
        ],
        Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: _getTextColor(isDark),
          ),
        ),
      ],
    );

    Widget button;

    switch (type) {
      case ButtonType.primary:
        button = _buildPrimaryButton(buttonChild, height, padding);
        break;
      case ButtonType.secondary:
        button = _buildSecondaryButton(buttonChild, height, padding, isDark);
        break;
      case ButtonType.outlined:
        button = _buildOutlinedButton(buttonChild, height, padding, isDark);
        break;
      case ButtonType.text:
        button = _buildTextButton(buttonChild, height, padding);
        break;
    }

    if (isFullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }

    return button;
  }

  Widget _buildPrimaryButton(Widget child, double height, EdgeInsets padding) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: gradient ?? AppColors.pinkGradient,
        borderRadius: BorderRadius.circular(
          borderRadius ?? AppDimensions.radiusMd,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(
            borderRadius ?? AppDimensions.radiusMd,
          ),
          child: Padding(
            padding: padding,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(
      Widget child,
      double height,
      EdgeInsets padding,
      bool isDark,
      ) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ??
            (isDark ? AppColors.darkCard : AppColors.lightCard),
        borderRadius: BorderRadius.circular(
          borderRadius ?? AppDimensions.radiusMd,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(
            borderRadius ?? AppDimensions.radiusMd,
          ),
          child: Padding(
            padding: padding,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }

  Widget _buildOutlinedButton(
      Widget child,
      double height,
      EdgeInsets padding,
      bool isDark,
      ) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        border: Border.all(
          color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(
          borderRadius ?? AppDimensions.radiusMd,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(
            borderRadius ?? AppDimensions.radiusMd,
          ),
          child: Padding(
            padding: padding,
            child: Center(child: child),
          ),
        ),
      ),
    );
  }

  Widget _buildTextButton(Widget child, double height, EdgeInsets padding) {
    return SizedBox(
      height: height,
      child: TextButton(
        onPressed: isLoading ? null : onPressed,
        style: TextButton.styleFrom(
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              borderRadius ?? AppDimensions.radiusSm,
            ),
          ),
        ),
        child: child,
      ),
    );
  }

  double _getHeight() {
    switch (size) {
      case ButtonSize.small:
        return AppDimensions.buttonHeightSm;
      case ButtonSize.medium:
        return AppDimensions.buttonHeightMd;
      case ButtonSize.large:
        return AppDimensions.buttonHeightLg;
    }
  }

  double _getFontSize() {
    switch (size) {
      case ButtonSize.small:
        return 14;
      case ButtonSize.medium:
        return 16;
      case ButtonSize.large:
        return 18;
    }
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case ButtonSize.small:
        return const EdgeInsets.symmetric(
          horizontal: AppDimensions.md,
          vertical: AppDimensions.sm,
        );
      case ButtonSize.medium:
        return const EdgeInsets.symmetric(
          horizontal: AppDimensions.lg,
          vertical: AppDimensions.sm + 4,
        );
      case ButtonSize.large:
        return const EdgeInsets.symmetric(
          horizontal: AppDimensions.xl,
          vertical: AppDimensions.md,
        );
    }
  }

  Color? _getTextColor(bool isDark) {
    if (textColor != null) return textColor;

    switch (type) {
      case ButtonType.primary:
        return AppColors.white;
      case ButtonType.secondary:
        return isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
      case ButtonType.outlined:
        return isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
      case ButtonType.text:
        return isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    }
  }
}