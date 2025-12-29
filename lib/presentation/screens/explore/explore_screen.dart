import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../data/models/room_model.dart';
import '../../../data/models/user_model.dart';
import '../../../providers/theme_provider.dart';
import '../../widgets/common/custom_avatar.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _selectedTab = 'Voice';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(isDark),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
              const Color(0xFF6B2D9E),
              const Color(0xFF4A1B7F),
              const Color(0xFF2E1554),
            ]
                : [
              const Color(0xFFF5E6FF),
              const Color(0xFFE8D4FF),
              const Color(0xFFDCC4FF),
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: [
              // Top Tabs (Hot, Video, Voice)
              SliverToBoxAdapter(
                child: _buildTopTabs(isDark),
              ),

              // Popular Events Banner
              SliverToBoxAdapter(
                child: _buildPopularEventsBanner(isDark),
              ),

              // Room List
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.paddingScreen,
                ),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      final rooms = _getMockRooms();
                      return _buildRoomCard(rooms[index], isDark);
                    },
                    childCount: _getMockRooms().length,
                  ),
                ),
              ),

              // Bottom spacing
              const SliverToBoxAdapter(
                child: SizedBox(height: 100),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(bool isDark) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: ShaderMask(
        shaderCallback: (bounds) => LinearGradient(
          colors: isDark
              ? [Colors.white, Colors.white70]
              : [Colors.black, Colors.black87],
        ).createShader(bounds),
        child: Text(
          'Explore',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.black,
            fontSize: 24,
          ),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withOpacity(0.15)
                : Colors.black.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(
              FeatherIcons.search,
              color: isDark ? Colors.white : Colors.black,
            ),
            onPressed: () {},
          ),
        ),
        Container(
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withOpacity(0.15)
                : Colors.black.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(
              FeatherIcons.bell,
              color: isDark ? Colors.white : Colors.black,
            ),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildTopTabs(bool isDark) {
    final tabs = ['Hot', 'Video', 'Voice'];

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingScreen,
        vertical: AppDimensions.md,
      ),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withOpacity(0.1)
            : Colors.black.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = _selectedTab == tab;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = tab),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? const LinearGradient(
                    colors: [
                      Color(0xFFFF1B8D),
                      Color(0xFFFF6B9D),
                    ],
                  )
                      : null,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: isSelected
                      ? [
                    BoxShadow(
                      color: const Color(0xFFFF1B8D).withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (tab == 'Hot')
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Icon(
                          FeatherIcons.trendingUp,
                          size: 16,
                          color: isSelected
                              ? Colors.white
                              : (isDark
                              ? Colors.white.withOpacity(0.7)
                              : Colors.black.withOpacity(0.7)),
                        ),
                      ),
                    if (tab == 'Video')
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Icon(
                          FeatherIcons.video,
                          size: 16,
                          color: isSelected
                              ? Colors.white
                              : (isDark
                              ? Colors.white.withOpacity(0.7)
                              : Colors.black.withOpacity(0.7)),
                        ),
                      ),
                    if (tab == 'Voice')
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Icon(
                          FeatherIcons.mic,
                          size: 16,
                          color: isSelected
                              ? Colors.white
                              : (isDark
                              ? Colors.white.withOpacity(0.7)
                              : Colors.black.withOpacity(0.7)),
                        ),
                      ),
                    Text(
                      tab,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : (isDark
                            ? Colors.white.withOpacity(0.7)
                            : Colors.black.withOpacity(0.7)),
                        fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPopularEventsBanner(bool isDark) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingScreen,
        vertical: AppDimensions.md,
      ),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFF1B8D),
            Color(0xFF9C27B0),
            Color(0xFF6B2D9E),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF1B8D).withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative elements
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            left: -30,
            bottom: -30,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),

          // Content
          Row(
            children: [
              // Firework emoji
              const Text(
                '🎆',
                style: TextStyle(fontSize: 40),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'POPULAR EVENTS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Join the hottest events now!',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  FeatherIcons.chevronRight,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRoomCard(RoomModel room, bool isDark) {
    return GestureDetector(
      onTap: () {
        context.push('/room/${room.id}', extra: room);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
              Colors.white.withOpacity(0.15),
              Colors.white.withOpacity(0.08),
            ]
                : [
              Colors.black.withOpacity(0.08),
              Colors.black.withOpacity(0.04),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : Colors.black.withOpacity(0.1),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Avatar with online indicator
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
                    ),
                  ),
                  child: CustomAvatar(
                    imageUrl: room.host.avatar,
                    name: room.host.username,
                    size: AvatarSize.lg,
                  ),
                ),
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: AppColors.online,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF2E1554)
                            : Colors.white,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),

            // Room Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Room name with flag
                  Row(
                    children: [
                      Text(
                        _getCountryFlag(room.host.countryCode ?? 'US'),
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          room.name,
                          style: TextStyle(
                            color: isDark ? Colors.white : Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Welcome message
                  Text(
                    room.welcomeMessage ?? 'Welcome to the room!',
                    style: TextStyle(
                      color: isDark
                          ? Colors.white.withOpacity(0.7)
                          : Colors.black.withOpacity(0.7),
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),

                  // Level badge and user count
                  Row(
                    children: [
                      // Level Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFFD700),
                              Color(0xFFFFA500),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFFD700).withOpacity(0.3),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.white,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Lv ${room.host.level}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),

                      // User count
                      Row(
                        children: [
                          Icon(
                            FeatherIcons.users,
                            size: 14,
                            color: isDark
                                ? Colors.white.withOpacity(0.7)
                                : Colors.black.withOpacity(0.7),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${room.participantCount}',
                            style: TextStyle(
                              color: isDark
                                  ? Colors.white.withOpacity(0.7)
                                  : Colors.black.withOpacity(0.7),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),

                      // Room type badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withOpacity(0.15)
                              : Colors.black.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              room.type == RoomType.video
                                  ? FeatherIcons.video
                                  : FeatherIcons.mic,
                              size: 12,
                              color: isDark
                                  ? Colors.white.withOpacity(0.9)
                                  : Colors.black.withOpacity(0.9),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              room.type == RoomType.video ? 'Video' : 'Voice',
                              style: TextStyle(
                                color: isDark
                                    ? Colors.white.withOpacity(0.9)
                                    : Colors.black.withOpacity(0.9),
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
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
    );
  }

  String _getCountryFlag(String countryCode) {
    final flags = {
      'US': '🇺🇸',
      'UK': '🇬🇧',
      'JP': '🇯🇵',
      'KR': '🇰🇷',
      'FR': '🇫🇷',
      'DE': '🇩🇪',
      'BR': '🇧🇷',
      'IN': '🇮🇳',
      'CN': '🇨🇳',
      'AU': '🇦🇺',
      'CA': '🇨🇦',
      'MX': '🇲🇽',
      'ES': '🇪🇸',
      'IT': '🇮🇹',
      'RU': '🇷🇺',
    };
    return flags[countryCode] ?? '🌍';
  }

  List<RoomModel> _getMockRooms() {
    final roomNames = [
      'Chill & Chat 🎵',
      'Late Night Vibes',
      'Music Lovers Only',
      'Gaming Squad 🎮',
      'Coffee Talk ☕',
      'Party Time 🎉',
      'Study Together 📚',
      'Karaoke Night 🎤',
      'Let\'s Talk',
      'Fun Zone',
    ];

    final welcomeMessages = [
      'Welcome! Let\'s have fun 🎉',
      'Join us for good vibes only ✨',
      'Hey there! Come chat 💬',
      'Music, fun, and friends! 🎵',
      'Let\'s make memories 🌟',
    ];

    return List.generate(
      10,
          (index) {
        final mockHost = UserModel(
          id: 'host_$index',
          username: _getDemoUserName(index).toLowerCase().replaceAll(' ', '_'),
          displayName: _getDemoUserName(index),
          avatar: 'https://i.pravatar.cc/150?img=${index + 10}',
          countryCode: _getDemoCountryCode(index),
          isOnline: true,
          level: (index % 30) + 1,
          followersCount: (index + 1) * 1000,
          createdAt: DateTime.now(),
        );

        final participants = List.generate(
          _getDemoViewerCount(index),
              (i) => UserModel(
            id: 'user_${index}_$i',
            username: 'user_$i',
            displayName: 'User $i',
            avatar: 'https://i.pravatar.cc/150?img=${(index + i) % 50}',
            isOnline: i % 3 == 0,
            createdAt: DateTime.now(),
          ),
        );

        return RoomModel(
          id: 'room_$index',
          name: roomNames[index % roomNames.length],
          description: 'Join us for fun and entertainment!',
          welcomeMessage: welcomeMessages[index % welcomeMessages.length],
          host: mockHost,
          type: index % 3 == 0 ? RoomType.video : RoomType.audio,
          category: _getRoomCategory(index),
          thumbnail: 'https://picsum.photos/seed/${index + 100}/400/600',
          participants: participants,
          speakers: participants.take(5).toList(),
          createdAt: DateTime.now(),
        );
      },
    );
  }

  String _getDemoUserName(int index) {
    final names = [
      'Alex Johnson',
      'Maria Garcia',
      'John Smith',
      'Emily Chen',
      'David Kim',
      'Sarah Miller',
      'Michael Brown',
      'Jessica Lee',
      'Chris Wilson',
      'Amanda Taylor',
    ];
    return names[index % names.length];
  }

  int _getDemoViewerCount(int index) {
    return (index + 1) * 23 + (index * 17);
  }

  String _getDemoCountryCode(int index) {
    final codes = ['US', 'UK', 'JP', 'KR', 'FR', 'DE', 'BR', 'IN', 'AU', 'CA'];
    return codes[index % codes.length];
  }

  RoomCategory _getRoomCategory(int index) {
    final categories = [
      RoomCategory.party,
      RoomCategory.music,
      RoomCategory.gaming,
      RoomCategory.talk,
      RoomCategory.casual,
    ];
    return categories[index % categories.length];
  }
}