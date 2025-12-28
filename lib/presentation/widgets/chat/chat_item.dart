import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../data/models/conversation_model.dart';
import '../common/custom_avatar.dart';

class ChatItem extends StatelessWidget {
  final ConversationModel conversation;
  final VoidCallback onTap;

  const ChatItem({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final otherUser = conversation.participants.first;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingScreen,
          vertical: AppDimensions.md,
        ),
        child: Row(
          children: [
            // Avatar
            CustomAvatar(
              imageUrl: conversation.isDirect
                  ? otherUser.avatar
                  : conversation.avatar,
              name: conversation.isDirect
                  ? otherUser.username
                  : conversation.name,
              size: AvatarSize.md,
              showOnlineIndicator: conversation.isDirect,
              isOnline: conversation.isDirect ? otherUser.isOnline : false,
            ),
            const SizedBox(width: AppDimensions.md),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and Time
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          conversation.isDirect
                              ? (otherUser.displayName ?? otherUser.username)
                              : (conversation.name ?? 'Group Chat'),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: conversation.hasUnread
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatTime(conversation.updatedAt),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: conversation.hasUnread
                              ? (isDark
                              ? AppColors.darkPrimary
                              : AppColors.lightPrimary)
                              : (isDark
                              ? AppColors.darkTextMuted
                              : AppColors.lightTextMuted),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Last Message
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          conversation.lastMessage?.content ??
                              'No messages yet',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: conversation.hasUnread
                                ? (isDark
                                ? AppColors.darkTextPrimary
                                : AppColors.lightTextPrimary)
                                : (isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (conversation.hasUnread) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            gradient: AppColors.pinkGradient,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            conversation.unreadCount > 99
                                ? '99+'
                                : '${conversation.unreadCount}',
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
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

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      return DateFormat('HH:mm').format(dateTime);
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return DateFormat('EEE').format(dateTime);
    } else {
      return DateFormat('MMM d').format(dateTime);
    }
  }
}