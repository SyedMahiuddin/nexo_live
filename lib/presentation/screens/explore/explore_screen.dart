import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../data/models/room_model.dart';
import '../../../data/models/user_model.dart';
import '../../widgets/common/epty_state.dart';
import '../../widgets/room/room_card.dart';
import '../../widgets/common/custom_avatar.dart';
import '../../widgets/common/custom_badge.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore'),
        actions: [
          IconButton(
            icon: const Icon(FeatherIcons.search),
            onPressed: () {
              // Navigate to search
            },
          ),
          IconButton(
            icon: const Icon(FeatherIcons.filter),
            onPressed: _showFilterSheet,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor:
          isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
          labelColor: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
          unselectedLabelColor:
          isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted,
          tabs: const [
            Tab(text: 'Rooms'),
            Tab(text: 'Users'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildRoomsTab(),
          _buildUsersTab(),
        ],
      ),
    );
  }

  Widget _buildRoomsTab() {
    return Column(
      children: [
        // Filter Chips
        _buildFilterChips(),

        // Popular Events Banner
        _buildPopularEventsBanner(),

        // Rooms Grid
        Expanded(
          child: _buildRoomsGrid(),
        ),
      ],
    );
  }

  Widget _buildFilterChips() {
    final filters = ['All', 'Chat', 'Games', 'Newcomers', 'Events', 'Party'];
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(vertical: AppDimensions.sm),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding:
        const EdgeInsets.symmetric(horizontal: AppDimensions.paddingScreen),
        itemCount: filters.length,
        separatorBuilder: (context, index) =>
        const SizedBox(width: AppDimensions.sm),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = filter == _selectedFilter;

          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = filter),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.md + 4,
                vertical: AppDimensions.sm,
              ),
              decoration: BoxDecoration(
                gradient: isSelected ? AppColors.primaryGradient : null,
                color: isSelected
                    ? null
                    : isDark
                    ? AppColors.darkCard
                    : AppColors.lightCard,
                borderRadius:
                BorderRadius.circular(AppDimensions.radiusRound),
              ),
              child: Center(
                child: Text(
                  filter,
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.white
                        : isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary,
                    fontSize: 14,
                    fontWeight:
                    isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPopularEventsBanner() {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.all(AppDimensions.paddingScreen),
      padding: const EdgeInsets.all(AppDimensions.lg),
      decoration: BoxDecoration(
        gradient: AppColors.pinkGradient,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      child: Row(
        children: [
          const Text('🎉', style: TextStyle(fontSize: 40)),
          const SizedBox(width: AppDimensions.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'POPULAR EVENTS',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Join the hottest events happening now!',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            FeatherIcons.chevronRight,
            color: AppColors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildRoomsGrid() {
    final rooms = _getMockRooms();

    if (rooms.isEmpty) {
      return const EmptyState(
        icon: '🎭',
        title: 'No Rooms Available',
        message: 'Check back later for active rooms',
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingScreen),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppDimensions.md,
        crossAxisSpacing: AppDimensions.md,
        childAspectRatio: 0.8,
      ),
      itemCount: rooms.length,
      itemBuilder: (context, index) {
        return RoomCard(
          room: rooms[index],
          onTap: () {
            // Navigate to room detail with context.push
            context.push('/room/${rooms[index].id}', extra: rooms[index]);
          },
        );
      },
    );
  }

  Widget _buildUsersTab() {
    final users = _getMockUsers();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.paddingScreen),
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.md),
          padding: const EdgeInsets.all(AppDimensions.md),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          ),
          child: Row(
            children: [
              CustomAvatar(
                imageUrl: user.avatar,
                name: user.username,
                size: AvatarSize.lg,
                showOnlineIndicator: true,
                isOnline: user.isOnline,
              ),
              const SizedBox(width: AppDimensions.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            user.displayName ?? user.username,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (user.isVerified)
                          const Icon(
                            Icons.verified,
                            color: AppColors.blue,
                            size: 18,
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '@${user.username}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        CustomBadge.level(text: 'Lv ${user.level}'),
                        const SizedBox(width: 8),
                        Text(
                          '${user.followersCount} followers',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppDimensions.sm),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark
                      ? AppColors.darkPrimary
                      : AppColors.lightPrimary,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.lg,
                    vertical: AppDimensions.sm,
                  ),
                ),
                child: const Text('Follow'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppDimensions.lg),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.darkCard
              : AppColors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(AppDimensions.radiusXl),
            topRight: Radius.circular(AppDimensions.radiusXl),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.darkTextMuted,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppDimensions.lg),
            Text(
              'Filter Options',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: AppDimensions.lg),
            // Add filter options here
            const Text('Filter options coming soon...'),
            SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
          ],
        ),
      ),
    );
  }

  List<RoomModel> _getMockRooms() {
    final mockHost = UserModel(
      id: '1',
      username: 'john_doe',
      displayName: 'John Doe',
      avatar: 'https://i.pravatar.cc/150?img=1',
      createdAt: DateTime.now(),
    );

    return List.generate(
      10,
          (index) => RoomModel(
        id: 'room_$index',
        name: _getRoomName(index),
        description: 'Join us for a fun conversation!',
        welcomeMessage: 'Welcome to the room! 👋',
        host: mockHost,
        type: index % 2 == 0 ? RoomType.audio : RoomType.video,
        category: _getRoomCategory(index),
        thumbnail: 'https://picsum.photos/seed/$index/400/300',
        participants: List.generate(
          (index + 1) * 10,
              (i) => UserModel(
            id: 'user_$i',
            username: 'user_$i',
            avatar: 'https://i.pravatar.cc/150?img=$i',
            createdAt: DateTime.now(),
          ),
        ),
        createdAt: DateTime.now(),
      ),
    );
  }

  List<UserModel> _getMockUsers() {
    return List.generate(
      15,
          (index) => UserModel(
        id: 'user_$index',
        username: 'user_$index',
        displayName: _getUserName(index),
        avatar: 'https://i.pravatar.cc/150?img=$index',
        isOnline: index % 3 == 0,
        isVerified: index % 5 == 0,
        level: (index % 10) + 1,
        followersCount: (index + 1) * 1000,
        createdAt: DateTime.now(),
      ),
    );
  }

  String _getRoomName(int index) {
    final names = [
      'Eat Code Sleep',
      'Music & Chill',
      'Debug Dreams',
      'Late Night Talk',
      'Party Time 🎉',
      'Gaming Squad',
      'Coffee Chat ☕',
      'Study Together',
      'Karaoke Night 🎤',
      'Book Club 📚',
    ];
    return names[index % names.length];
  }

  RoomCategory _getRoomCategory(int index) {
    final categories = RoomCategory.values;
    return categories[index % categories.length];
  }

  String _getUserName(int index) {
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
}