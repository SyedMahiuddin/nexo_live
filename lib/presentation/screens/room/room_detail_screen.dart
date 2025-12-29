import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../data/models/room_model.dart';
import '../../../data/models/user_model.dart';
import '../../widgets/common/custom_avatar.dart';

class RoomDetailScreen extends StatefulWidget {
  final RoomModel room;

  const RoomDetailScreen({
    super.key,
    required this.room,
  });

  @override
  State<RoomDetailScreen> createState() => _RoomDetailScreenState();
}

class _RoomDetailScreenState extends State<RoomDetailScreen>
    with TickerProviderStateMixin {
  bool _isMuted = false;
  bool _isFavorite = false;
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  final List<Map<String, String>> _chatMessages = [];

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 0.3, end: 0.8).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    // Simulate users joining
    _simulateUserJoining();
  }

  void _simulateUserJoining() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _chatMessages.insert(0, {
            'user': 'Emma',
            'message': 'joined the room 🎉',
            'type': 'join',
          });
        });
      }
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _chatMessages.insert(0, {
            'user': 'Alex',
            'message': 'Welcome everyone! 👋',
            'type': 'message',
          });
        });
      }
    });

    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _chatMessages.insert(0, {
            'user': 'Sofia',
            'message': 'joined the room ✨',
            'type': 'join',
          });
        });
      }
    });
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [
              const Color(0xFF1A0A2E),
              const Color(0xFF2D1B4E),
              const Color(0xFF1A0A2E),
              const Color(0xFF0D0518),
            ]
                : [
              const Color(0xFFF5E6FF),
              const Color(0xFFE8D4FF),
              const Color(0xFFDCC4FF),
              const Color(0xFFD0B4FF),
            ],
            stops: const [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Background glow effects
            _buildBackgroundEffects(isDark),

            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Top Room Info Card
                  _buildRoomInfoCard(isDark),

                  // Participants Grid
                  Expanded(
                    child: _buildParticipantsSection(isDark),
                  ),

                  // Chat Feed
                  _buildChatFeed(isDark),

                  // Bottom Control Bar
                  _buildControlBar(isDark),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundEffects(bool isDark) {
    if (!isDark) return const SizedBox.shrink();

    return Stack(
      children: [
        // Pink glow top right
        Positioned(
          top: -100,
          right: -100,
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
                      const Color(0xFFFF1B8D).withOpacity(_glowAnimation.value * 0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        // Purple glow left
        Positioned(
          top: 200,
          left: -150,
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
                      Colors.transparent,
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        // Blue glow bottom
        Positioned(
          bottom: -50,
          right: 50,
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
                      const Color(0xFF3B82F6).withOpacity(_glowAnimation.value * 0.2),
                      Colors.transparent,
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

  Widget _buildRoomInfoCard(bool isDark) {
    // Safe ID substring
    final roomId = widget.room.id.length > 8
        ? widget.room.id.substring(0, 8).toUpperCase()
        : widget.room.id.toUpperCase();

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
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
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.1)
              : Colors.black.withOpacity(0.1),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Back button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.black.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    FeatherIcons.chevronLeft,
                    color: isDark ? Colors.white : Colors.black,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Room info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          _getCountryFlag(widget.room.host.countryCode ?? 'US'),
                          style: const TextStyle(fontSize: 18),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            widget.room.name,
                            style: TextStyle(
                              color: isDark ? Colors.white : Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          FeatherIcons.hash,
                          size: 12,
                          color: isDark
                              ? Colors.white.withOpacity(0.6)
                              : Colors.black.withOpacity(0.6),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'ID: $roomId', // Using safe roomId
                          style: TextStyle(
                            color: isDark
                                ? Colors.white.withOpacity(0.6)
                                : Colors.black.withOpacity(0.6),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(
                          FeatherIcons.users,
                          size: 12,
                          color: isDark
                              ? Colors.white.withOpacity(0.6)
                              : Colors.black.withOpacity(0.6),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${widget.room.participantCount}',
                          style: TextStyle(
                            color: isDark
                                ? Colors.white.withOpacity(0.6)
                                : Colors.black.withOpacity(0.6),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Action buttons
              Row(
                children: [
                  _buildIconButton(
                    icon: _isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: _isFavorite ? const Color(0xFFFF1B8D) : null,
                    isDark: isDark,
                    onTap: () => setState(() => _isFavorite = !_isFavorite),
                  ),
                  const SizedBox(width: 8),
                  _buildIconButton(
                    icon: FeatherIcons.share2,
                    isDark: isDark,
                    onTap: () {},
                  ),
                  const SizedBox(width: 8),
                  _buildIconButton(
                    icon: FeatherIcons.moreVertical,
                    isDark: isDark,
                    onTap: () => _showRoomSettings(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton({
    required dynamic icon,
    required bool isDark,
    required VoidCallback onTap,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.1)
              : Colors.black.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: color ?? (isDark ? Colors.white : Colors.black),
          size: 20,
        ),
      ),
    );
  }

  Widget _buildParticipantsSection(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Host/Main Speaker
          _buildHostSection(isDark),

          const SizedBox(height: 30),

          // Speakers Row
          _buildSpeakersRow(isDark),

          const SizedBox(height: 30),

          // Listeners Grid
          _buildListenersGrid(isDark),
        ],
      ),
    );
  }

  Widget _buildHostSection(bool isDark) {
    return Column(
      children: [
        // Host avatar with glow
        AnimatedBuilder(
          animation: _glowAnimation,
          builder: (context, child) {
            return Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFFF1B8D),
                    const Color(0xFF9C27B0),
                    const Color(0xFF3B82F6),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF1B8D)
                        .withOpacity(_glowAnimation.value * 0.5),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1A0A2E)
                      : const Color(0xFFF5E6FF),
                  shape: BoxShape.circle,
                ),
                child: CustomAvatar(
                  imageUrl: widget.room.host.avatar,
                  name: widget.room.host.username,
                  size: AvatarSize.xl,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),

        // Host name with crown
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('👑', style: TextStyle(fontSize: 18)),
            const SizedBox(width: 6),
            Text(
              widget.room.host.displayName ?? widget.room.host.username,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),

        // Host badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text(
            '🎤 Host',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSpeakersRow(bool isDark) {
    final speakers = widget.room.speakers.take(4).toList();
    if (speakers.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 12),
          child: Text(
            'Speakers',
            style: TextStyle(
              color: isDark
                  ? Colors.white.withOpacity(0.7)
                  : Colors.black.withOpacity(0.7),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: speakers.map((speaker) {
            return _buildParticipantAvatar(
              user: speaker,
              isDark: isDark,
              isSpeaking: true,
              size: AvatarSize.lg,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildListenersGrid(bool isDark) {
    final listeners = widget.room.participants
        .where((p) => !widget.room.speakers.contains(p))
        .take(12)
        .toList();

    if (listeners.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 12),
          child: Row(
            children: [
              Text(
                'Listeners',
                style: TextStyle(
                  color: isDark
                      ? Colors.white.withOpacity(0.7)
                      : Colors.black.withOpacity(0.7),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.1)
                      : Colors.black.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${listeners.length}',
                  style: TextStyle(
                    color: isDark
                        ? Colors.white.withOpacity(0.7)
                        : Colors.black.withOpacity(0.7),
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.center,
          children: listeners.map((listener) {
            return _buildParticipantAvatar(
              user: listener,
              isDark: isDark,
              isSpeaking: false,
              size: AvatarSize.md,
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildParticipantAvatar({
    required UserModel user,
    required bool isDark,
    required bool isSpeaking,
    required AvatarSize size,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isSpeaking
                    ? const LinearGradient(
                  colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
                )
                    : null,
                border: isSpeaking
                    ? null
                    : Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.2)
                      : Colors.black.withOpacity(0.2),
                  width: 2,
                ),
                boxShadow: isSpeaking
                    ? [
                  BoxShadow(
                    color: const Color(0xFFFF1B8D).withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ]
                    : null,
              ),
              child: CustomAvatar(
                imageUrl: user.avatar,
                name: user.username,
                size: size,
              ),
            ),
            // Mic indicator
            if (isSpeaking)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark
                          ? const Color(0xFF1A0A2E)
                          : const Color(0xFFF5E6FF),
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    FeatherIcons.mic,
                    color: Colors.white,
                    size: 10,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          user.displayName?.split(' ').first ?? user.username,
          style: TextStyle(
            color: isDark
                ? Colors.white.withOpacity(0.9)
                : Colors.black.withOpacity(0.9),
            fontSize: size == AvatarSize.lg ? 13 : 11,
            fontWeight: FontWeight.w500,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildChatFeed(bool isDark) {
    return Container(
      height: 100,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            isDark
                ? Colors.black.withOpacity(0.3)
                : Colors.white.withOpacity(0.3),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListView.builder(
        reverse: true,
        itemCount: _chatMessages.length,
        itemBuilder: (context, index) {
          final message = _chatMessages[index];
          final isJoin = message['type'] == 'join';

          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isJoin
                        ? const Color(0xFFFF1B8D).withOpacity(0.2)
                        : (isDark
                        ? Colors.white.withOpacity(0.1)
                        : Colors.black.withOpacity(0.1)),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isJoin
                          ? const Color(0xFFFF1B8D).withOpacity(0.3)
                          : Colors.transparent,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isJoin)
                        const Text('✨ ', style: TextStyle(fontSize: 12)),
                      Text(
                        message['user']!,
                        style: TextStyle(
                          color: const Color(0xFFFF1B8D),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        message['message']!,
                        style: TextStyle(
                          color: isDark
                              ? Colors.white.withOpacity(0.9)
                              : Colors.black.withOpacity(0.9),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildControlBar(bool isDark) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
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
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.1)
              : Colors.black.withOpacity(0.1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Chat input
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.black.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    FeatherIcons.smile,
                    color: isDark
                        ? Colors.white.withOpacity(0.6)
                        : Colors.black.withOpacity(0.6),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Say something...',
                      style: TextStyle(
                        color: isDark
                            ? Colors.white.withOpacity(0.5)
                            : Colors.black.withOpacity(0.5),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Mic button
          GestureDetector(
            onTap: () => setState(() => _isMuted = !_isMuted),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: _isMuted
                    ? null
                    : const LinearGradient(
                  colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
                ),
                color: _isMuted
                    ? (isDark
                    ? Colors.white.withOpacity(0.1)
                    : Colors.black.withOpacity(0.1))
                    : null,
                shape: BoxShape.circle,
                boxShadow: _isMuted
                    ? null
                    : [
                  BoxShadow(
                    color: const Color(0xFFFF1B8D).withOpacity(0.4),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Icon(
                _isMuted ? FeatherIcons.micOff : FeatherIcons.mic,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 8),

          // Message button
          _buildControlButton(
            icon: FeatherIcons.messageCircle,
            isDark: isDark,
            onTap: () {},
          ),
          const SizedBox(width: 8),

          // Grid button
          _buildControlButton(
            icon: FeatherIcons.grid,
            isDark: isDark,
            onTap: () {},
          ),
          const SizedBox(width: 8),

          // Gift button
          GestureDetector(
            onTap: () => _showGiftSheet(),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFD700).withOpacity(0.4),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                FeatherIcons.gift,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.white.withOpacity(0.1)
              : Colors.black.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isDark ? Colors.white : Colors.black,
          size: 22,
        ),
      ),
    );
  }

  void _showRoomSettings() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A0A2E) : Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.3)
                    : Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Room Settings',
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            _buildSettingsOption(
              icon: FeatherIcons.userPlus,
              title: 'Invite Friends',
              isDark: isDark,
              onTap: () {},
            ),
            _buildSettingsOption(
              icon: FeatherIcons.share2,
              title: 'Share Room',
              isDark: isDark,
              onTap: () {},
            ),
            _buildSettingsOption(
              icon: FeatherIcons.alertCircle,
              title: 'Report Room',
              isDark: isDark,
              onTap: () {},
              isDestructive: true,
            ),
            _buildSettingsOption(
              icon: FeatherIcons.logOut,
              title: 'Leave Room',
              isDark: isDark,
              onTap: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              isDestructive: true,
            ),
            SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsOption({
    required IconData icon,
    required String title,
    required bool isDark,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isDestructive
              ? AppColors.error.withOpacity(0.1)
              : (isDark
              ? Colors.white.withOpacity(0.1)
              : Colors.black.withOpacity(0.1)),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isDestructive
              ? AppColors.error
              : (isDark ? Colors.white : Colors.black),
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isDestructive
              ? AppColors.error
              : (isDark ? Colors.white : Colors.black),
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Icon(
        FeatherIcons.chevronRight,
        color: isDark
            ? Colors.white.withOpacity(0.5)
            : Colors.black.withOpacity(0.5),
      ),
      onTap: onTap,
    );
  }

  void _showGiftSheet() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A0A2E) : Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withOpacity(0.3)
                    : Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Send Gift',
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                itemCount: 12,
                itemBuilder: (context, index) {
                  final gifts = [
                    '❤️', '🌹', '💎', '🎁', '🏆', '👑',
                    '🚀', '⭐', '🎉', '🔥', '💫', '🎈'
                  ];
                  final prices = [
                    10, 20, 50, 100, 200, 500,
                    1000, 2000, 5000, 10000, 20000, 50000
                  ];

                  return GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Gift ${gifts[index]} sent!'),
                          backgroundColor: const Color(0xFFFF1B8D),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withOpacity(0.1)
                            : Colors.black.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withOpacity(0.1)
                              : Colors.black.withOpacity(0.1),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            gifts[index],
                            style: const TextStyle(fontSize: 28),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('🪙', style: TextStyle(fontSize: 10)),
                              const SizedBox(width: 2),
                              Text(
                                '${prices[index]}',
                                style: TextStyle(
                                  color: isDark
                                      ? Colors.white.withOpacity(0.7)
                                      : Colors.black.withOpacity(0.7),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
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
    };
    return flags[countryCode] ?? '🌍';
  }
}