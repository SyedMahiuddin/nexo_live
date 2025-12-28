import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../data/models/room_model.dart';
import '../common/custom_avatar.dart';
import '../common/custom_badge.dart';

class RoomCard extends StatelessWidget {
  final RoomModel room;
  final VoidCallback? onTap;

  const RoomCard({
    super.key,
    required this.room,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 250, // fixed height matching your desired grid item
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withOpacity(isDark ? 0.3 : 0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ... all the children inside RoomCard
            ],
          ),
        ),
      ),
    );

  }

  Widget _buildPlaceholderThumbnail(bool isDark) {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            isDark ? AppColors.darkCard : AppColors.lightCard,
            isDark ? AppColors.darkBackground : AppColors.lightBackground,
          ],
        ),
      ),
      child: Center(
        child: Icon(
          FeatherIcons.users,
          size: 48,
          color: isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted,
        ),
      ),
    );
  }

  Color _getCategoryColor(RoomCategory category) {
    switch (category) {
      case RoomCategory.party:
        return AppColors.pink;
      case RoomCategory.music:
        return AppColors.purple;
      case RoomCategory.gaming:
        return AppColors.orange;
      case RoomCategory.talk:
        return AppColors.blue;
      case RoomCategory.casual:
        return AppColors.success;
      case RoomCategory.loud:
        return AppColors.error;
      case RoomCategory.love:
        return AppColors.pinkLight;
    }
  }
}
