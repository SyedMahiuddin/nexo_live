import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../data/models/room_model.dart';
import '../../../data/models/user_model.dart';
import '../common/custom_avatar.dart';
import '../common/custom_badge.dart';

class StreamCard extends StatelessWidget {
  final String streamId;
  final String thumbnailUrl;
  final String userAvatarUrl;
  final String userName;
  final int viewerCount;
  final bool isLive;
  final String countryCode;
  final String roomType;

  const StreamCard({
    super.key,
    required this.streamId,
    required this.thumbnailUrl,
    required this.userAvatarUrl,
    required this.userName,
    required this.viewerCount,
    required this.isLive,
    required this.countryCode,
    required this.roomType,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Create a mock room model and navigate
        final mockRoom = _createMockRoom();
        context.push('/room/${mockRoom.id}', extra: mockRoom);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Thumbnail
              Image.network(
                thumbnailUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.darkCard,
                    child: const Center(
                      child: Icon(
                        FeatherIcons.image,
                        color: AppColors.darkTextMuted,
                        size: 48,
                      ),
                    ),
                  );
                },
              ),

              // Gradient Overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.black.withOpacity(0.4),
                      AppColors.transparent,
                      AppColors.black.withOpacity(0.7),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(AppDimensions.sm + 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Row (Country, Viewers, Live)
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.black.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            countryCode,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const Spacer(),
                        if (isLive) const CustomBadge.live(),
                      ],
                    ),

                    const SizedBox(height: 4),

                    // Viewer Count
                    Row(
                      children: [
                        const Icon(
                          FeatherIcons.eye,
                          color: AppColors.white,
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _formatViewerCount(viewerCount),
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Room Type Badge
                    CustomBadge(
                      text: roomType,
                      backgroundColor: AppColors.darkCard.withOpacity(0.8),
                    ),

                    const SizedBox(height: 8),

                    // User Info
                    Row(
                      children: [
                        CustomAvatar(
                          imageUrl: userAvatarUrl,
                          name: userName,
                          size: AvatarSize.sm,
                          hasBorder: true,
                          borderColor: AppColors.white,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            userName,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatViewerCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  // Create a mock room model for navigation
  RoomModel _createMockRoom() {
    final mockHost = UserModel(
      id: streamId,
      username: userName.toLowerCase().replaceAll(' ', '_'),
      displayName: userName,
      avatar: userAvatarUrl,
      countryCode: countryCode,
      isOnline: true,
      createdAt: DateTime.now(),
    );

    // Generate mock participants
    final participants = List.generate(
      viewerCount > 20 ? 20 : viewerCount,
          (index) => UserModel(
        id: 'user_$index',
        username: 'user_$index',
        displayName: 'User ${index + 1}',
        avatar: 'https://i.pravatar.cc/150?img=$index',
        isOnline: true,
        createdAt: DateTime.now(),
      ),
    );

    return RoomModel(
      id: streamId,
      name: '$userName\'s Room',
      description: 'Join us for an amazing conversation!',
      welcomeMessage: 'Welcome to the room! 👋',
      host: mockHost,
      type: roomType == 'Video Room' ? RoomType.video : RoomType.audio,
      category: RoomCategory.casual,
      thumbnail: thumbnailUrl,
      participants: participants,
      speakers: participants.take(3).toList(),
      createdAt: DateTime.now(),
    );
  }
}