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
        final mockRoom = _createMockRoom();
        context.push('/room/${mockRoom.id}', extra: mockRoom);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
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
                      Colors.black.withOpacity(0.3),
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                    ],
                    stops: const [0.0, 0.4, 1.0],
                  ),
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Row (Country & Viewers)
                    Row(
                      children: [
                        _buildCountryFlag(),
                        const Spacer(),
                        _buildViewerCount(),
                      ],
                    ),

                    const Spacer(),

                    // Room Type Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF7C4DFF), Color(0xFF536DFE)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            roomType == 'Video Room'
                                ? Icons.videocam_rounded
                                : Icons.mic_rounded,
                            color: Colors.white,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            roomType == 'Video Room' ? 'Video Room' : 'Audio Room',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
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

  Widget _buildCountryFlag() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _getCountryFlag(countryCode),
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildViewerCount() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.remove_red_eye_rounded,
            color: Colors.white,
            size: 14,
          ),
          const SizedBox(width: 4),
          Text(
            _formatViewerCount(viewerCount),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _getCountryFlag(String code) {
    final flags = {
      'US': '🇺🇸',
      'UK': '🇬🇧',
      'JP': '🇯🇵',
      'KR': '🇰🇷',
      'FR': '🇫🇷',
      'DE': '🇩🇪',
      'BR': '🇧🇷',
      'IN': '🇮🇳',
      'SA': '🇸🇦',
      'EG': '🇪🇬',
    };
    return flags[code] ?? '🌍';
  }

  String _formatViewerCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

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