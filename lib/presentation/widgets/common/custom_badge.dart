import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

enum BadgeType { live, level, category, count }

class CustomBadge extends StatelessWidget {
  final String text;
  final BadgeType type;
  final Color? backgroundColor;
  final Color? textColor;
  final IconData? icon;
  final bool isPulsing;

  const CustomBadge({
    super.key,
    required this.text,
    this.type = BadgeType.category,
    this.backgroundColor,
    this.textColor,
    this.icon,
    this.isPulsing = false,
  });

  const CustomBadge.live({
    super.key,
    this.text = 'LIVE',
    this.backgroundColor,
    this.textColor,
    this.icon,
  })  : type = BadgeType.live,
        isPulsing = true;

  const CustomBadge.level({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.icon,
  })  : type = BadgeType.level,
        isPulsing = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    Widget badge = Container(
      padding: _getPadding(),
      decoration: BoxDecoration(
        color: _getBackgroundColor(isDark),
        gradient: type == BadgeType.level ? AppColors.goldGradient : null,
        borderRadius: BorderRadius.circular(AppDimensions.radiusRound),
        border: type == BadgeType.level
            ? Border.all(color: AppColors.white.withOpacity(0.3), width: 1)
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 12,
              color: _getTextColor(isDark),
            ),
            const SizedBox(width: 4),
          ],
          if (type == BadgeType.live && isPulsing) ...[
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: _getFontSize(),
              fontWeight: FontWeight.w600,
              color: _getTextColor(isDark),
              height: 1,
            ),
          ),
        ],
      ),
    );

    if (isPulsing && type == BadgeType.live) {
      return _PulsingBadge(child: badge);
    }

    return badge;
  }

  EdgeInsets _getPadding() {
    switch (type) {
      case BadgeType.live:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
      case BadgeType.level:
        return const EdgeInsets.symmetric(horizontal: 10, vertical: 4);
      case BadgeType.category:
        return const EdgeInsets.symmetric(horizontal: 8, vertical: 4);
      case BadgeType.count:
        return const EdgeInsets.symmetric(horizontal: 6, vertical: 2);
    }
  }

  double _getFontSize() {
    switch (type) {
      case BadgeType.live:
        return 10;
      case BadgeType.level:
        return 11;
      case BadgeType.category:
        return 11;
      case BadgeType.count:
        return 10;
    }
  }

  Color _getBackgroundColor(bool isDark) {
    if (backgroundColor != null) return backgroundColor!;

    switch (type) {
      case BadgeType.live:
        return AppColors.live;
      case BadgeType.level:
        return Colors.transparent;
      case BadgeType.category:
        return isDark
            ? AppColors.darkCard.withOpacity(0.8)
            : AppColors.white.withOpacity(0.9);
      case BadgeType.count:
        return AppColors.error;
    }
  }

  Color _getTextColor(bool isDark) {
    if (textColor != null) return textColor!;

    switch (type) {
      case BadgeType.live:
        return AppColors.white;
      case BadgeType.level:
        return AppColors.white;
      case BadgeType.category:
        return isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
      case BadgeType.count:
        return AppColors.white;
    }
  }
}

class _PulsingBadge extends StatefulWidget {
  final Widget child;

  const _PulsingBadge({required this.child});

  @override
  State<_PulsingBadge> createState() => _PulsingBadgeState();
}

class _PulsingBadgeState extends State<_PulsingBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: widget.child,
    );
  }
}