import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/room_model.dart';
import '../../../data/models/user_model.dart';
import '../../../data/models/game_model.dart';
import '../../../providers/theme_provider.dart';
import '../../widgets/common/custom_avatar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  String _selectedFilter = 'Nearby';
  late PageController _carouselController;
  int _currentCarouselIndex = 0;
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _carouselController = PageController(
      viewportFraction: 0.85,
      initialPage: 0,
    );

    _glowController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 0.3, end: 0.6).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _carouselController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final rooms = _getMockRooms();

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
              const Color(0xFF1A0A2E),
              const Color(0xFF16082A),
              const Color(0xFF0D0518),
              const Color(0xFF080312),
            ]
                : [
              const Color(0xFFF8F0FF),
              const Color(0xFFF0E5FF),
              const Color(0xFFE8DAFF),
              const Color(0xFFE0D0FF),
            ],
            stops: const [0.0, 0.3, 0.6, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Ambient background effects
            if (isDark) _buildAmbientEffects(),

            // Main content
            SafeArea(
              bottom: false,
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Premium App Bar
                  SliverToBoxAdapter(
                    child: _buildPremiumAppBar(isDark),
                  ),

                  // Featured Carousel Section
                  SliverToBoxAdapter(
                    child: _buildFeaturedCarousel(rooms.take(5).toList(), isDark),
                  ),

                  // 🎮 Games Section - NEW
                  SliverToBoxAdapter(
                    child: _buildGamesSection(isDark),
                  ),

                  // Filter Tabs
                  SliverToBoxAdapter(
                    child: _buildFilterTabs(isDark),
                  ),

                  // Section Title
                  SliverToBoxAdapter(
                    child: _buildSectionTitle(isDark),
                  ),

                  // Premium Room Grid
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    sliver: SliverGrid(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.72,
                      ),
                      delegate: SliverChildBuilderDelegate(
                            (context, index) {
                          return _buildPremiumRoomCard(
                            rooms[index + 5],
                            isDark,
                            index,
                          );
                        },
                        childCount: rooms.length - 5,
                      ),
                    ),
                  ),

                  // Bottom spacing for navigation
                  const SliverToBoxAdapter(
                    child: SizedBox(height: 100),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🎮 NEW: Games Section Widget
  Widget _buildGamesSection(bool isDark) {
    final games = _getMockGames();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFD700).withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      FeatherIcons.target,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Play & Win',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      Text(
                        'Games with friends',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark
                              ? Colors.white.withOpacity(0.5)
                              : Colors.black.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => context.push('/games'),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF1B8D).withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Row(
                    children: [
                      Text(
                        'View All',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        FeatherIcons.arrowRight,
                        size: 14,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Games Horizontal List
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: games.length,
            itemBuilder: (context, index) {
              return _buildGameCard(games[index], isDark, index);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGameCard(GameModel game, bool isDark, int index) {
    final gradients = [
      const [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
      const [Color(0xFF3B82F6), Color(0xFF9333EA)],
      const [Color(0xFFFFD700), Color(0xFFFFA500)],
      const [Color(0xFF10B981), Color(0xFF059669)],
      const [Color(0xFFFF6B4A), Color(0xFFFF8C6B)],
    ];

    final gradient = gradients[index % gradients.length];

    return GestureDetector(
      onTap: () => context.push('/games'),
      child: Container(
        width: 130,
        margin: const EdgeInsets.only(right: 14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
              Colors.white.withOpacity(0.12),
              Colors.white.withOpacity(0.05),
            ]
                : [
              Colors.black.withOpacity(0.06),
              Colors.black.withOpacity(0.02),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark
                ? Colors.white.withOpacity(0.1)
                : Colors.black.withOpacity(0.08),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Game Icon
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: gradient),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: gradient[0].withOpacity(0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  game.thumbnailUrl,
                  style: const TextStyle(fontSize: 28),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Game Name
            Text(
              game.name,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),

            // Players count
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  FeatherIcons.users,
                  size: 11,
                  color: isDark
                      ? Colors.white.withOpacity(0.5)
                      : Colors.black.withOpacity(0.5),
                ),
                const SizedBox(width: 4),
                Text(
                  '${game.playerCount}+ playing',
                  style: TextStyle(
                    fontSize: 10,
                    color: isDark
                        ? Colors.white.withOpacity(0.5)
                        : Colors.black.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Mock Games Data
  List<GameModel> _getMockGames() {
    return [
      GameModel(
        id: 'game_1',
        name: 'Ludo',
        description: 'Classic board game',
        thumbnailUrl: '🎲',
        category: GameCategory.casual,
        playerCount: 1250,
      ),
      GameModel(
        id: 'game_2',
        name: 'Quiz',
        description: 'Test your knowledge',
        thumbnailUrl: '🧠',
        category: GameCategory.puzzle,
        playerCount: 890,
      ),
      GameModel(
        id: 'game_3',
        name: 'Bingo',
        description: 'Lucky numbers',
        thumbnailUrl: '🎯',
        category: GameCategory.casual,
        playerCount: 2100,
      ),
      GameModel(
        id: 'game_4',
        name: 'Cards',
        description: 'Play with friends',
        thumbnailUrl: '🃏',
        category: GameCategory.strategy,
        playerCount: 650,
      ),
      GameModel(
        id: 'game_5',
        name: 'Spin Wheel',
        description: 'Try your luck',
        thumbnailUrl: '🎡',
        category: GameCategory.casual,
        playerCount: 3200,
      ),
    ];
  }

  // ... REST OF THE EXISTING CODE REMAINS THE SAME ...
  // (Keep all other methods from the previous home_screen.dart)

  Widget _buildAmbientEffects() {
    return Stack(
      children: [
        Positioned(
          top: -100,
          right: -80,
          child: AnimatedBuilder(
            animation: _glowAnimation,
            builder: (context, child) {
              return Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFFF1B8D).withOpacity(_glowAnimation.value * 0.25),
                      const Color(0xFFFF1B8D).withOpacity(0),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Positioned(
          top: 200,
          left: -120,
          child: AnimatedBuilder(
            animation: _glowAnimation,
            builder: (context, child) {
              return Container(
                width: 350,
                height: 350,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF9C27B0).withOpacity(_glowAnimation.value * 0.2),
                      const Color(0xFF9C27B0).withOpacity(0),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Positioned(
          bottom: 100,
          right: -50,
          child: AnimatedBuilder(
            animation: _glowAnimation,
            builder: (context, child) {
              return Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF3B82F6).withOpacity(_glowAnimation.value * 0.15),
                      const Color(0xFF3B82F6).withOpacity(0),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPremiumAppBar(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Colors.white, Color(0xFFFF6B9D)],
                ).createShader(bounds),
                child: Text(
                  AppStrings.appName,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Discover amazing rooms',
                style: TextStyle(
                  fontSize: 13,
                  color: isDark
                      ? Colors.white.withOpacity(0.5)
                      : Colors.black.withOpacity(0.5),
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildAppBarIconButton(
                icon: FeatherIcons.search,
                isDark: isDark,
                onTap: () {},
              ),
              const SizedBox(width: 12),
              _buildAppBarIconButton(
                icon: FeatherIcons.bell,
                isDark: isDark,
                hasNotification: true,
                onTap: () {},
              ),
              const SizedBox(width: 12),
              _buildAppBarIconButton(
                icon: isDark ? FeatherIcons.sun : FeatherIcons.moon,
                isDark: isDark,
                onTap: () {
                  context.read<ThemeProvider>().toggleTheme();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAppBarIconButton({
    required IconData icon,
    required bool isDark,
    required VoidCallback onTap,
    bool hasNotification = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                  Colors.white.withOpacity(0.15),
                  Colors.white.withOpacity(0.05),
                ]
                    : [
                  Colors.black.withOpacity(0.08),
                  Colors.black.withOpacity(0.03),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.black.withOpacity(0.08),
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  icon,
                  color: isDark ? Colors.white : Colors.black,
                  size: 20,
                ),
                if (hasNotification)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isDark
                              ? const Color(0xFF1A0A2E)
                              : Colors.white,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedCarousel(List<RoomModel> featuredRooms, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      FeatherIcons.zap,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Featured Rooms',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.1)
                      : Colors.black.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Text(
                      'See All',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isDark
                            ? Colors.white.withOpacity(0.7)
                            : Colors.black.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      FeatherIcons.chevronRight,
                      size: 14,
                      color: isDark
                          ? Colors.white.withOpacity(0.7)
                          : Colors.black.withOpacity(0.7),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 220,
          child: PageView.builder(
            controller: _carouselController,
            onPageChanged: (index) {
              setState(() => _currentCarouselIndex = index);
            },
            itemCount: featuredRooms.length,
            itemBuilder: (context, index) {
              return _buildFeaturedCard(
                featuredRooms[index],
                isDark,
                index == _currentCarouselIndex,
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(featuredRooms.length, (index) {
            final isActive = index == _currentCarouselIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isActive ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                gradient: isActive
                    ? const LinearGradient(
                  colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
                )
                    : null,
                color: isActive
                    ? null
                    : (isDark
                    ? Colors.white.withOpacity(0.3)
                    : Colors.black.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildFeaturedCard(RoomModel room, bool isDark, bool isActive) {
    return GestureDetector(
      onTap: () => context.push('/room/${room.id}', extra: room),
      child: AnimatedScale(
        scale: isActive ? 1.0 : 0.92,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: isActive ? 1.0 : 0.6,
          duration: const Duration(milliseconds: 300),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: isActive
                  ? [
                BoxShadow(
                  color: const Color(0xFFFF1B8D).withOpacity(0.3),
                  blurRadius: 30,
                  offset: const Offset(0, 15),
                ),
              ]
                  : null,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    room.thumbnail ?? 'https://picsum.photos/seed/${room.id}/800/600',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFF6B2D9E), Color(0xFF2E1554)],
                          ),
                        ),
                      );
                    },
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.3),
                          Colors.black.withOpacity(0.8),
                        ],
                        stops: const [0.0, 0.5, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    right: 16,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFFF1B8D).withOpacity(0.4),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                'LIVE',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(FeatherIcons.eye, color: Colors.white, size: 14),
                                  const SizedBox(width: 6),
                                  Text(
                                    _formatCount(room.participantCount),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(24),
                        bottomRight: Radius.circular(24),
                      ),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withOpacity(0.2),
                                Colors.black.withOpacity(0.6),
                              ],
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
                                  ),
                                ),
                                child: CustomAvatar(
                                  imageUrl: room.host.avatar,
                                  name: room.host.username,
                                  size: AvatarSize.md,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          _getCountryFlag(room.host.countryCode ?? 'US'),
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            room.name,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      room.host.displayName ?? room.host.username,
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.7),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  gradient: room.type == RoomType.video
                                      ? const LinearGradient(
                                    colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
                                  )
                                      : const LinearGradient(
                                    colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      room.type == RoomType.video ? FeatherIcons.video : FeatherIcons.mic,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      room.type == RoomType.video ? 'Video' : 'Audio',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterTabs(bool isDark) {
    final filters = ['Nearby', 'Popular', 'Featured', 'Explore'];

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 28, 20, 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.08) : Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
        ),
      ),
      child: Row(
        children: filters.map((filter) {
          final isSelected = _selectedFilter == filter;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedFilter = filter),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? const LinearGradient(colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)])
                      : null,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected
                      ? [BoxShadow(color: const Color(0xFFFF1B8D).withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))]
                      : null,
                ),
                child: Center(
                  child: Text(
                    filter,
                    style: TextStyle(
                      color: isSelected ? Colors.white : (isDark ? Colors.white.withOpacity(0.6) : Colors.black.withOpacity(0.6)),
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSectionTitle(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'All Rooms',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Icon(FeatherIcons.sliders, size: 18, color: isDark ? Colors.white.withOpacity(0.5) : Colors.black.withOpacity(0.5)),
              const SizedBox(width: 6),
              Text('Filter', style: TextStyle(fontSize: 13, color: isDark ? Colors.white.withOpacity(0.5) : Colors.black.withOpacity(0.5))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumRoomCard(RoomModel room, bool isDark, int index) {
    return GestureDetector(
      onTap: () => context.push('/room/${room.id}', extra: room),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                room.thumbnail ?? 'https://picsum.photos/seed/${room.id}/400/600',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [const Color(0xFF6B2D9E).withOpacity(0.8), const Color(0xFF2E1554).withOpacity(0.8)],
                      ),
                    ),
                  );
                },
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.2), Colors.black.withOpacity(0.85)],
                    stops: const [0.0, 0.4, 1.0],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), borderRadius: BorderRadius.circular(8)),
                              child: Text(_getCountryFlag(room.host.countryCode ?? 'US'), style: const TextStyle(fontSize: 14)),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)]),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(width: 5, height: 5, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                              const SizedBox(width: 4),
                              const Text('LIVE', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        gradient: room.type == RoomType.video
                            ? LinearGradient(colors: [const Color(0xFFFF1B8D).withOpacity(0.9), const Color(0xFFFF6B9D).withOpacity(0.9)])
                            : LinearGradient(colors: [const Color(0xFF3B82F6).withOpacity(0.9), const Color(0xFF9333EA).withOpacity(0.9)]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(room.type == RoomType.video ? FeatherIcons.video : FeatherIcons.mic, color: Colors.white, size: 11),
                          const SizedBox(width: 4),
                          Text(room.type == RoomType.video ? 'Video' : 'Audio', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(1.5),
                          decoration: const BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)])),
                          child: CustomAvatar(imageUrl: room.host.avatar, name: room.host.username, size: AvatarSize.sm),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            room.host.displayName ?? room.host.username,
                            style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(FeatherIcons.eye, color: Colors.white, size: 12),
                              const SizedBox(width: 5),
                              Text(_formatCount(room.participantCount), style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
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

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  String _getCountryFlag(String countryCode) {
    final flags = {'US': '🇺🇸', 'UK': '🇬🇧', 'JP': '🇯🇵', 'KR': '🇰🇷', 'FR': '🇫🇷', 'DE': '🇩🇪', 'BR': '🇧🇷', 'IN': '🇮🇳', 'CN': '🇨🇳', 'AU': '🇦🇺', 'CA': '🇨🇦', 'MX': '🇲🇽'};
    return flags[countryCode] ?? '🌍';
  }

  List<RoomModel> _getMockRooms() {
    final roomNames = ['Chill Vibes Only 🎵', 'Late Night Talk Show', 'Music & Coffee ☕', 'Gaming Legends 🎮', 'Party Time 🎉', 'Deep Conversations', 'Acoustic Sessions', 'Comedy Night 😂', 'Karaoke Stars 🌟', 'Study With Me 📚', 'Debate Club', 'Cooking Together 🍳', 'Travel Stories ✈️', 'Tech Talk 💻', 'Movie Discussion 🎬', 'Book Club 📖', 'Fitness Motivation 💪', 'Art & Design 🎨', 'Language Exchange', 'Midnight Vibes'];
    return List.generate(20, (index) {
      final mockHost = UserModel(id: 'host_$index', username: _getDemoUserName(index).toLowerCase().replaceAll(' ', '_'), displayName: _getDemoUserName(index), avatar: 'https://i.pravatar.cc/150?img=${index + 1}', countryCode: _getDemoCountryCode(index), isOnline: true, level: (index % 30) + 1, followersCount: (index + 1) * 1000, createdAt: DateTime.now());
      final participants = List.generate(_getDemoViewerCount(index), (i) => UserModel(id: 'user_${index}_$i', username: 'user_$i', displayName: 'User $i', avatar: 'https://i.pravatar.cc/150?img=${(index + i) % 50}', isOnline: i % 3 == 0, createdAt: DateTime.now()));
      return RoomModel(id: 'room_$index', name: roomNames[index % roomNames.length], description: 'Join us for fun!', welcomeMessage: 'Welcome! 🎉', host: mockHost, type: index % 3 == 0 ? RoomType.video : RoomType.audio, category: _getRoomCategory(index), thumbnail: 'https://picsum.photos/seed/${index + 100}/400/600', participants: participants, speakers: participants.take(5).toList(), createdAt: DateTime.now());
    });
  }

  String _getDemoUserName(int index) {
    final names = ['Alex Johnson', 'Maria Garcia', 'John Smith', 'Emily Chen', 'David Kim', 'Sarah Miller', 'Michael Brown', 'Jessica Lee', 'Chris Wilson', 'Amanda Taylor'];
    return names[index % names.length];
  }

  int _getDemoViewerCount(int index) => (index + 1) * 47 + (index * 23);

  String _getDemoCountryCode(int index) {
    final codes = ['US', 'UK', 'JP', 'KR', 'FR', 'DE', 'BR', 'IN', 'AU', 'CA'];
    return codes[index % codes.length];
  }

  RoomCategory _getRoomCategory(int index) {
    final categories = [RoomCategory.party, RoomCategory.music, RoomCategory.gaming, RoomCategory.talk, RoomCategory.casual];
    return categories[index % categories.length];
  }
}