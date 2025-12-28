import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../data/models/room_model.dart';
import '../../../data/models/user_model.dart';
import '../../../providers/theme_provider.dart';
import '../../widgets/home/stream_card.dart';
import '../../widgets/home/stream_filter_chips.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedFilter = 'Nearby';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ShaderMask(
              shaderCallback: (bounds) => AppColors.pinkGradient.createShader(bounds),
              child: Text(
                AppStrings.appName,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(FeatherIcons.search),
            onPressed: () {
              // Navigate to search
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(FeatherIcons.bell),
                onPressed: () {
                  // Navigate to notifications
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '3',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          IconButton(
            icon: Icon(
              isDark ? FeatherIcons.sun : FeatherIcons.moon,
            ),
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme();
            },
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Filter Chips
          SliverToBoxAdapter(
            child: StreamFilterChips(
              selectedFilter: _selectedFilter,
              onFilterSelected: (filter) {
                setState(() => _selectedFilter = filter);
              },
            ),
          ),

          // Stream Grid
          SliverPadding(
            padding: const EdgeInsets.all(AppDimensions.paddingScreen),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: AppDimensions.md,
                crossAxisSpacing: AppDimensions.md,
                childAspectRatio: 0.75,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final rooms = _getMockRooms();
                  final room = rooms[index];

                  return StreamCard(
                    streamId: room.id,
                    thumbnailUrl: room.thumbnail ?? 'https://picsum.photos/seed/${room.id}/400/600',
                    userAvatarUrl: room.host.avatar ?? 'https://i.pravatar.cc/150?img=$index',
                    userName: room.host.displayName ?? room.host.username,
                    viewerCount: room.participantCount,
                    isLive: true,
                    countryCode: room.host.countryCode ?? 'US',
                    roomType: room.type == RoomType.video ? 'Video Room' : 'Audio Room',
                  );
                },
                childCount: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<RoomModel> _getMockRooms() {
    return List.generate(
      20,
          (index) {
        final mockHost = UserModel(
          id: 'host_$index',
          username: _getDemoUserName(index).toLowerCase().replaceAll(' ', '_'),
          displayName: _getDemoUserName(index),
          avatar: 'https://i.pravatar.cc/150?img=$index',
          countryCode: _getDemoCountryCode(index),
          isOnline: true,
          level: (index % 10) + 1,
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
          name: '${_getDemoUserName(index)}\'s Room',
          description: 'Join us for fun and entertainment!',
          welcomeMessage: 'Welcome! Let\'s have a great time 🎉',
          host: mockHost,
          type: index % 2 == 0 ? RoomType.video : RoomType.audio,
          category: _getRoomCategory(index),
          thumbnail: 'https://picsum.photos/seed/$index/400/600',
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
    ];
    return names[index % names.length];
  }

  int _getDemoViewerCount(int index) {
    return (index + 1) * 50 + (index * 13);
  }

  String _getDemoCountryCode(int index) {
    final codes = ['US', 'UK', 'JP', 'KR', 'FR', 'DE', 'BR', 'IN'];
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