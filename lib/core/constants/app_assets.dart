// lib/core/constants/app_assets.dart

class AppAssets {
  AppAssets._();

  // App Info
  static const String appName = 'AUDIO Live';
  static const String appVersion = '1.0.0';

  // Emoji Illustrations (Work immediately, no downloads needed!)
  static const String welcomeEmoji = '👋';
  static const String emptyChat = '💬';
  static const String emptyRoom = '🎭';
  static const String emptyNotification = '🔔';
  static const String noFriends = '👥';
  static const String gift = '🎁';
  static const String party = '🎉';
  static const String music = '🎵';
  static const String gaming = '🎮';
  static const String trophy = '🏆';
  static const String crown = '👑';
  static const String diamond = '💎';
  static const String coin = '🪙';
  static const String fire = '🔥';
  static const String star = '⭐';
  static const String heart = '❤️';
  static const String wave = '👋';

  // Network Assets (Fallbacks)
  static String getAvatarUrl(String name, {int size = 200}) {
    return 'https://ui-avatars.com/api/?name=${Uri.encodeComponent(name)}&size=$size&background=random&bold=true';
  }

  static String getPlaceholderImage({int width = 400, int height = 400}) {
    return 'https://picsum.photos/$width/$height';
  }

  // Local Assets (use when available)
  static const String logo = 'assets/images/logo/app_logo.png';
  static const String logoWhite = 'assets/images/logo/app_logo_white.png';

  // Check if using local assets
  static const bool useLocalAssets = false; // Change to true when you have assets
}