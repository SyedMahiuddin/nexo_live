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
  String _selectedTab = 'Hot';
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
                  // Top Navigation Tabs
                  SliverToBoxAdapter(
                    child: _buildTopTabs(isDark),
                  ),

                  // Featured Banner (replaces carousel)
                  SliverToBoxAdapter(
                    child: _buildFeaturedBanner(isDark),
                  ),

                  // Feature Cards Row (Charm, CP, Room)
                  SliverToBoxAdapter(
                    child: _buildFeatureCards(isDark),
                  ),

                  // Filter Tabs
                  SliverToBoxAdapter(
                    child: _buildFilterTabs(isDark),
                  ),

                  // Premium Room Grid with decorative borders
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 20,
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
                          return _buildDecorativeRoomCard(
                            rooms[index],
                            isDark,
                            index,
                          );
                        },
                        childCount: rooms.length,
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

  Widget _buildTopTabs(bool isDark) {
    final tabs = [
      {'label': 'Hot', 'icon': FeatherIcons.trendingUp},
      {'label': 'Followed', 'icon': FeatherIcons.heart},
      {'label': 'Notes', 'icon': FeatherIcons.fileText},
      {'label': 'Search', 'icon': FeatherIcons.search},
      {'label': 'Castle', 'icon': FeatherIcons.award},
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: tabs.map((tab) {
            final isSelected = _selectedTab == tab['label'] as String;
            return GestureDetector(
              onTap: () => setState(() => _selectedTab = tab['label'] as String),
              child: Container(
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? const LinearGradient(
                    colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
                  )
                      : null,
                  color: isSelected
                      ? null
                      : (isDark
                      ? Colors.white.withOpacity(0.1)
                      : Colors.black.withOpacity(0.05)),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFFFF1B8D)
                        : (isDark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.black.withOpacity(0.08)),
                    width: 2,
                  ),
                  boxShadow: isSelected
                      ? [
                    BoxShadow(
                      color: const Color(0xFFFF1B8D).withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                      : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      tab['icon'] as IconData,
                      color: isSelected
                          ? Colors.white
                          : (isDark
                          ? Colors.white.withOpacity(0.7)
                          : Colors.black.withOpacity(0.7)),
                      size: 16,
                    ),
                    if (tab['label'] == 'Hot' || tab['label'] == 'Followed') ...[
                      const SizedBox(width: 6),
                      Text(
                        tab['label'] as String,
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : (isDark
                              ? Colors.white.withOpacity(0.7)
                              : Colors.black.withOpacity(0.7)),
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildFeaturedBanner(bool isDark) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      height: 160,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D), Color(0xFF9C27B0)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF1B8D).withOpacity(0.4),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative pattern overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  // Background network image
                  Positioned.fill(
                    child: Image.network(
                      "https://casinolandia.com/wp-content/uploads/2024/11/Vulcans-Gold-Win2.jpg",
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(),
                        );
                      },
                    ),
                  ),
                  // Gradient overlay
                  // Container(
                  //   decoration: BoxDecoration(
                  //     gradient: LinearGradient(
                  //       begin: Alignment.topCenter,
                  //       end: Alignment.bottomCenter,
                  //       colors: [
                  //         Colors.black.withOpacity(0.3),
                  //         Colors.black.withOpacity(0.6),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  // // Content
                  // Padding(
                  //   padding: const EdgeInsets.all(14),
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         children: [
                  //           Text(
                  //             "Games",
                  //             style: const TextStyle(
                  //               color: Colors.white,
                  //               fontSize: 18,
                  //               fontWeight: FontWeight.bold,
                  //               shadows: [
                  //                 Shadow(
                  //                   color: Colors.black45,
                  //                   offset: Offset(1, 1),
                  //                   blurRadius: 3,
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //
                  //         ],
                  //       ),
                  //
                  //     ],
                  //   ),
                  // ),
                ],
              ),
            ),
          ),
          // Center(
          //   child: Column(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: [
          //       const Icon(
          //         FeatherIcons.zap,
          //         color: Colors.white,
          //         size: 40,
          //       ),
          //       const SizedBox(height: 12),
          //       const Text(
          //         'Featured Games',
          //         style: TextStyle(
          //           fontSize: 28,
          //           fontWeight: FontWeight.bold,
          //           color: Colors.white,
          //           letterSpacing: 0.5,
          //         ),
          //       ),
          //       const SizedBox(height: 4),
          //       Text(
          //         'Discover amazing live rooms',
          //         style: TextStyle(
          //           fontSize: 14,
          //           color: Colors.white.withOpacity(0.8),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildFeatureCards(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [
          // Charm Card - larger left card
          Expanded(
            child: _buildFeatureCard(
              title: 'Charm',
              gradient: const LinearGradient(
                colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
              ),
              icon: FeatherIcons.gift,
              isDark: isDark,
              height: 200,
            ),
          ),
          const SizedBox(width: 12),
          // Right Column with CP and Room
          Expanded(
            child: Column(
              children: [
                // CP Card
                _buildFeatureCard(
                  title: 'CP',
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF6B9D), Color(0xFFFFB6D9)],
                  ),
                  icon: FeatherIcons.heart,
                  isDark: isDark,
                  height: 94,
                ),
                const SizedBox(height: 12),
                // Room Card
                _buildFeatureCard(
                  title: 'Room',
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                  ),
                  icon: FeatherIcons.home,
                  isDark: isDark,
                  height: 94,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required Gradient gradient,
    required IconData icon,
    required bool isDark,
    required double height,
  }) {

    String imageCover=title=="Charm"?
        "https://pbs.twimg.com/media/GGTLlNPWwAAp8IH.jpg":
    title == 'CP'?"https://img.mrq.com/flicker-test/header_twilight_princess_5d3d20a1e2.jpg":
    "https://www.gamingintelligence.com/studio-showcase/wp-content/uploads/sites/6/2024/12/Pragmatic_TwilightPrincess.jpg";
    return GestureDetector(
      onTap: () {
        if (title == 'Charm' || title == 'CP' || title == 'Room') {
          context.push('/games');
        }
      },
      child: Container(
        height: height,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Background network image
              Positioned.fill(
                child: Image.network(
                  imageCover,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: BoxDecoration(gradient: gradient),
                    );
                  },
                ),
              ),
              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.3),
                      Colors.black.withOpacity(0.6),
                    ],
                  ),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(
                                color: Colors.black45,
                                offset: Offset(1, 1),
                                blurRadius: 3,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            icon,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    // Small avatars at bottom
                    if (height > 100)
                      Row(
                        children: List.generate(3, (index) {
                          return Container(
                            margin: const EdgeInsets.only(right: 6),
                            child: CircleAvatar(
                              radius: 16,
                              backgroundColor: Colors.white,
                              child: CircleAvatar(
                                radius: 14,
                                backgroundImage: NetworkImage(
                                  'https://i.pravatar.cc/150?img=${index + 1}',
                                ),
                              ),
                            ),
                          );
                        }),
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
      ],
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

  Widget _buildDecorativeRoomCard(RoomModel room, bool isDark, int index) {
    // Frame assets for top 3
    String? frameAsset;
    bool hasFrame = index < 3;

    if (index == 0) {
      frameAsset = 'assets/frames/first.png';
    } else if (index == 1) {
      frameAsset = 'assets/frames/second.png';
    } else if (index == 2) {
      frameAsset = 'assets/frames/third.png';
    }

    return GestureDetector(
      onTap: () => context.push('/room/${room.id}', extra: room),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Main card content with conditional padding
          Padding(
            padding: hasFrame ? const EdgeInsets.all(5) : EdgeInsets.zero,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(hasFrame ? 15 : 20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(hasFrame ? 12 : 17),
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
                              colors: [
                                const Color(0xFF6B2D9E).withOpacity(0.8),
                                const Color(0xFF2E1554).withOpacity(0.8),
                              ],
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
                            Colors.black.withOpacity(0.2),
                            Colors.black.withOpacity(0.85),
                          ],
                          stops: const [0.0, 0.4, 1.0],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(hasFrame ? 10 : 14),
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
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.3),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      _getCountryFlag(room.host.countryCode ?? 'US'),
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 5,
                                      height: 5,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    const Text(
                                      'LIVE',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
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
                                  ? LinearGradient(
                                colors: [
                                  const Color(0xFFFF1B8D).withOpacity(0.9),
                                  const Color(0xFFFF6B9D).withOpacity(0.9),
                                ],
                              )
                                  : LinearGradient(
                                colors: [
                                  const Color(0xFF3B82F6).withOpacity(0.9),
                                  const Color(0xFF9333EA).withOpacity(0.9),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  room.type == RoomType.video ? FeatherIcons.video : FeatherIcons.mic,
                                  color: Colors.white,
                                  size: 11,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  room.type == RoomType.video ? 'Video' : 'Audio',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(1.5),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
                                  ),
                                ),
                                child: CustomAvatar(
                                  imageUrl: room.host.avatar,
                                  name: room.host.username,
                                  size: AvatarSize.sm,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  room.host.displayName ?? room.host.username,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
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
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(FeatherIcons.eye, color: Colors.white, size: 12),
                                    const SizedBox(width: 5),
                                    Text(
                                      _formatCount(room.participantCount),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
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
                  ],
                ),
              ),
            ),
          ),

          // Frame overlay for top 3 items
          if (frameAsset != null)
            Positioned.fill(
              child: IgnorePointer(
                child: Image.asset(
                  frameAsset,
                  fit: BoxFit.fill,
                ),
              ),
            ),

          // Friends badge (for some rooms)
          if (index % 3 == 0 && index > 2)
            Positioned(
              top: 8,
              right: 8,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'Friends',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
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

// Custom Painter for Banner Pattern
class _BannerPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Draw decorative wave patterns
    for (int i = 0; i < 5; i++) {
      final path = Path();
      path.moveTo(0, size.height * 0.3 + (i * 10));

      for (double x = 0; x < size.width; x += 20) {
        path.quadraticBezierTo(
          x + 10,
          size.height * 0.3 + (i * 10) - 5,
          x + 20,
          size.height * 0.3 + (i * 10),
        );
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}