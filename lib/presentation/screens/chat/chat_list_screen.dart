import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../data/models/conversation_model.dart';
import '../../../data/models/user_model.dart';
import '../../../data/models/message_model.dart';
import '../../widgets/chat/chat_item.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/epty_state.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  bool _showRoomChats = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(
            icon: const Icon(FeatherIcons.search),
            onPressed: () {
              // Navigate to search
            },
          ),
          IconButton(
            icon: const Icon(FeatherIcons.edit),
            onPressed: () {
              // Start new chat
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Toggle between Room Chats and Direct Messages
          Container(
            margin: const EdgeInsets.all(AppDimensions.paddingScreen),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightCard,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildToggleButton(
                    'Room Chats',
                    _showRoomChats,
                        () => setState(() => _showRoomChats = true),
                    isDark,
                  ),
                ),
                Expanded(
                  child: _buildToggleButton(
                    'Direct',
                    !_showRoomChats,
                        () => setState(() => _showRoomChats = false),
                    isDark,
                  ),
                ),
              ],
            ),
          ),

          // Chat List
          Expanded(
            child: _buildChatList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Start new chat
        },
        backgroundColor:
        isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
        child: const Icon(Icons.message, color: AppColors.white),
      ),
    );
  }

  Widget _buildToggleButton(
      String text, bool isSelected, VoidCallback onTap, bool isDark) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.sm + 4),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.primaryGradient : null,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isSelected
                  ? AppColors.white
                  : isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChatList() {
    final conversations = _getMockConversations();

    if (conversations.isEmpty) {
      return EmptyState(
        icon: '💬',
        title: 'No Chats Yet',
        message: 'Start a conversation with someone!',
        action: CustomButton(
          text: 'Start Chat',
          onPressed: () {},
          gradient: AppColors.pinkGradient,
          isFullWidth: false,
        ),
      );
    }

    return ListView.builder(
      itemCount: conversations.length,
      itemBuilder: (context, index) {
        return ChatItem(
          conversation: conversations[index],
          onTap: () {
            // Navigate to chat detail
          },
        );
      },
    );
  }

  List<ConversationModel> _getMockConversations() {
    return List.generate(
      10,
          (index) {
        final user = UserModel(
          id: 'user_$index',
          username: 'user_$index',
          displayName: _getUserName(index),
          avatar: 'https://i.pravatar.cc/150?img=$index',
          isOnline: index % 3 == 0,
          createdAt: DateTime.now(),
        );

        final lastMessage = MessageModel(
          id: 'msg_$index',
          conversationId: 'conv_$index',
          sender: user,
          type: MessageType.text,
          content: _getLastMessage(index),
          createdAt: DateTime.now().subtract(Duration(hours: index)),
        );

        return ConversationModel(
          id: 'conv_$index',
          type: _showRoomChats
              ? ConversationType.room
              : ConversationType.direct,
          name: _showRoomChats ? 'Room Chat ${index + 1}' : null,
          participants: [user],
          lastMessage: lastMessage,
          unreadCount: index % 3 == 0 ? (index % 5) + 1 : 0,
          createdAt: DateTime.now().subtract(Duration(days: index)),
          updatedAt: DateTime.now().subtract(Duration(hours: index)),
        );
      },
    );
  }

  String _getUserName(int index) {
    final names = [
      'Alex Johnson',
      'Maria Garcia',
      'John Smith',
      'Emily Chen',
      'David Kim',
    ];
    return names[index % names.length];
  }

  String _getLastMessage(int index) {
    final messages = [
      'Hey! How are you doing?',
      'Thanks for the help!',
      'See you tomorrow 👋',
      'That sounds great!',
      'I\'ll be there in 5 minutes',
    ];
    return messages[index % messages.length];
  }
}