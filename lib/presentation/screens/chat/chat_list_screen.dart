import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../data/models/conversation_model.dart';
import '../../../data/models/user_model.dart';
import '../../../data/models/message_model.dart';
import '../../../providers/theme_provider.dart';
import '../../widgets/common/custom_avatar.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen>
    with SingleTickerProviderStateMixin {
  String _selectedTab = 'Direct';
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 0.3, end: 0.6).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );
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
        child: Stack(
          children: [
            // Background glow effects
            if (isDark) _buildBackgroundEffects(),

            // Main content
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  // Tab Toggle
                  _buildTabToggle(isDark),

                  // Online Friends
                  _buildOnlineFriends(isDark),

                  // Chat List
                  Expanded(
                    child: _buildChatList(isDark),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFAB(isDark),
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
          'Chats',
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
              FeatherIcons.edit,
              color: isDark ? Colors.white : Colors.black,
            ),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildBackgroundEffects() {
    return Stack(
      children: [
        Positioned(
          top: -50,
          right: -100,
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
                      const Color(0xFFFF1B8D).withOpacity(_glowAnimation.value * 0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Positioned(
          bottom: 200,
          left: -100,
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
                      const Color(0xFF9C27B0).withOpacity(_glowAnimation.value * 0.2),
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

  Widget _buildTabToggle(bool isDark) {
    final tabs = ['Direct', 'Rooms', 'Requests'];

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
                    colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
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
                child: Center(
                  child: Text(
                    tab,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : (isDark
                          ? Colors.white.withOpacity(0.7)
                          : Colors.black.withOpacity(0.7)),
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      fontSize: 14,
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

  Widget _buildOnlineFriends(bool isDark) {
    final onlineUsers = _getMockOnlineUsers();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingScreen,
          ),
          child: Row(
            children: [
              Text(
                'Online Now',
                style: TextStyle(
                  color: isDark
                      ? Colors.white.withOpacity(0.9)
                      : Colors.black.withOpacity(0.9),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.online.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${onlineUsers.length}',
                  style: TextStyle(
                    color: AppColors.online,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingScreen,
            ),
            itemCount: onlineUsers.length,
            itemBuilder: (context, index) {
              final user = onlineUsers[index];
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: _buildOnlineUserItem(user, isDark),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildOnlineUserItem(UserModel user, bool isDark) {
    return Column(
      children: [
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
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF2E1554)
                      : const Color(0xFFF5E6FF),
                  shape: BoxShape.circle,
                ),
                child: CustomAvatar(
                  imageUrl: user.avatar,
                  name: user.username,
                  size: AvatarSize.md,
                ),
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
                        : const Color(0xFFF5E6FF),
                    width: 2,
                  ),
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
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildChatList(bool isDark) {
    final conversations = _getMockConversations();

    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.black.withOpacity(0.2)
            : Colors.white.withOpacity(0.3),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.only(top: 20),
          itemCount: conversations.length,
          itemBuilder: (context, index) {
            return _buildChatItem(conversations[index], isDark);
          },
        ),
      ),
    );
  }

  Widget _buildChatItem(ConversationModel conversation, bool isDark) {
    final otherUser = conversation.participants.first;
    final hasUnread = conversation.unreadCount > 0;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingScreen,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: hasUnread
              ? [
            const Color(0xFFFF1B8D).withOpacity(isDark ? 0.15 : 0.1),
            const Color(0xFF9C27B0).withOpacity(isDark ? 0.1 : 0.05),
          ]
              : [
            isDark
                ? Colors.white.withOpacity(0.08)
                : Colors.black.withOpacity(0.05),
            isDark
                ? Colors.white.withOpacity(0.04)
                : Colors.black.withOpacity(0.02),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: hasUnread
            ? Border.all(
          color: const Color(0xFFFF1B8D).withOpacity(0.3),
          width: 1,
        )
            : null,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: otherUser.isOnline
                    ? const LinearGradient(
                  colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
                )
                    : null,
                border: otherUser.isOnline
                    ? null
                    : Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.3)
                      : Colors.black.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: CustomAvatar(
                imageUrl: otherUser.avatar,
                name: otherUser.username,
                size: AvatarSize.md,
              ),
            ),
            if (otherUser.isOnline)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: AppColors.online,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark
                          ? const Color(0xFF2E1554)
                          : const Color(0xFFF5E6FF),
                      width: 2,
                    ),
                  ),
                ),
              ),
          ],
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                otherUser.displayName ?? otherUser.username,
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                  fontWeight: hasUnread ? FontWeight.w600 : FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ),
            Text(
              _formatTime(conversation.updatedAt),
              style: TextStyle(
                color: hasUnread
                    ? const Color(0xFFFF1B8D)
                    : (isDark
                    ? Colors.white.withOpacity(0.5)
                    : Colors.black.withOpacity(0.5)),
                fontSize: 12,
              ),
            ),
          ],
        ),
        subtitle: Row(
          children: [
            Expanded(
              child: Text(
                conversation.lastMessage?.content ?? 'Start a conversation',
                style: TextStyle(
                  color: hasUnread
                      ? (isDark
                      ? Colors.white.withOpacity(0.9)
                      : Colors.black.withOpacity(0.9))
                      : (isDark
                      ? Colors.white.withOpacity(0.6)
                      : Colors.black.withOpacity(0.6)),
                  fontSize: 14,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (hasUnread)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  conversation.unreadCount > 99
                      ? '99+'
                      : '${conversation.unreadCount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        onTap: () {
          // Navigate to chat detail
        },
      ),
    );
  }

  Widget _buildFAB(bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 80),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF1B8D).withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: const Icon(
          FeatherIcons.edit3,
          color: Colors.white,
        ),
      ),
    );
  }

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d';
    } else {
      return '${dateTime.day}/${dateTime.month}';
    }
  }

  List<UserModel> _getMockOnlineUsers() {
    return List.generate(
      8,
          (index) => UserModel(
        id: 'online_$index',
        username: 'user_$index',
        displayName: _getRandomName(index),
        avatar: 'https://i.pravatar.cc/150?img=${index + 20}',
        isOnline: true,
        createdAt: DateTime.now(),
      ),
    );
  }

  List<ConversationModel> _getMockConversations() {
    return List.generate(
      15,
          (index) {
        final user = UserModel(
          id: 'user_$index',
          username: 'user_$index',
          displayName: _getRandomName(index),
          avatar: 'https://i.pravatar.cc/150?img=${index + 30}',
          isOnline: index % 3 == 0,
          createdAt: DateTime.now(),
        );

        final lastMessage = MessageModel(
          id: 'msg_$index',
          conversationId: 'conv_$index',
          sender: user,
          type: MessageType.text,
          content: _getRandomMessage(index),
          createdAt: DateTime.now().subtract(Duration(hours: index)),
        );

        return ConversationModel(
          id: 'conv_$index',
          type: ConversationType.direct,
          participants: [user],
          lastMessage: lastMessage,
          unreadCount: index % 4 == 0 ? (index % 5) + 1 : 0,
          createdAt: DateTime.now().subtract(Duration(days: index)),
          updatedAt: DateTime.now().subtract(Duration(hours: index)),
        );
      },
    );
  }

  String _getRandomName(int index) {
    final names = [
      'Emma Wilson',
      'Alex Chen',
      'Sofia Garcia',
      'Michael Brown',
      'Olivia Davis',
      'James Miller',
      'Isabella Taylor',
      'William Moore',
      'Mia Johnson',
      'Benjamin Lee',
    ];
    return names[index % names.length];
  }

  String _getRandomMessage(int index) {
    final messages = [
      'Hey! How are you? 👋',
      'That sounds amazing! 🎉',
      'See you tomorrow!',
      'Thanks for the help 💜',
      'Let\'s catch up soon!',
      'Haha that\'s so funny 😂',
      'I\'m on my way',
      'Can you call me?',
      'Love this! ❤️',
      'Perfect, thanks!',
    ];
    return messages[index % messages.length];
  }
}