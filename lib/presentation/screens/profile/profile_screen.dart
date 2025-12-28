import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../providers/theme_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../widgets/common/custom_avatar.dart';
import '../../widgets/common/custom_badge.dart';
import '../../widgets/common/custom_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.currentUser;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Gradient
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.pinkGradient,
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CustomAvatar(
                        imageUrl: user?.avatar,
                        name: user?.username ?? 'User',
                        size: AvatarSize.xl,
                        hasBorder: true,
                        borderColor: AppColors.white,
                      ),
                      const SizedBox(height: AppDimensions.md),
                      Text(
                        user?.displayName ?? user?.username ?? 'Guest',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '@${user?.username ?? 'guest'}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: AppDimensions.md),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(FeatherIcons.settings, color: AppColors.white),
                onPressed: () {
                  // Navigate to settings
                },
              ),
            ],
          ),

          // Stats Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingScreen),
              child: Row(
                children: [
                  Expanded(
                    child: _buildStatCard(
                      context,
                      '${user?.visitorsCount ?? 0}',
                      'Visitors',
                      FeatherIcons.eye,
                      isDark,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.md),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      '${user?.followingCount ?? 0}',
                      'Following',
                      FeatherIcons.userCheck,
                      isDark,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.md),
                  Expanded(
                    child: _buildStatCard(
                      context,
                      '${user?.followersCount ?? 0}',
                      'Followers',
                      FeatherIcons.users,
                      isDark,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Level & VIP Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingScreen,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: CustomCard(
                      padding: const EdgeInsets.all(AppDimensions.md),
                      gradient: AppColors.goldGradient,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            FeatherIcons.award,
                            color: AppColors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Level ${user?.level ?? 1}',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.md),
                  Expanded(
                    child: CustomCard(
                      padding: const EdgeInsets.all(AppDimensions.md),
                      gradient: AppColors.primaryGradient,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            FeatherIcons.star,
                            color: AppColors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            user?.isVip == true ? 'VIP Member' : 'Join VIP',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bio Section
          if (user?.bio != null)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingScreen),
                child: CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(FeatherIcons.fileText, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Bio',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppDimensions.sm),
                      Text(
                        user!.bio!,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // Menu Items
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingScreen),
              child: Column(
                children: [
                  _buildMenuItem(
                    context,
                    'Wallet',
                    '${user?.coins ?? 0} coins',
                    FeatherIcons.dollarSign,
                        () {},
                  ),
                  _buildMenuItem(
                    context,
                    'Diamonds',
                    '${user?.diamonds ?? 0} diamonds',
                    FeatherIcons.gift,
                        () {},
                  ),
                  _buildMenuItem(
                    context,
                    'My Rooms',
                    'View your rooms',
                    FeatherIcons.home,
                        () {},
                  ),
                  _buildMenuItem(
                    context,
                    'Friends',
                    '${user?.friendsCount ?? 0} friends',
                    FeatherIcons.users,
                        () {},
                  ),
                  _buildMenuItem(
                    context,
                    'Theme',
                    isDark ? 'Dark Mode' : 'Light Mode',
                    isDark ? FeatherIcons.moon : FeatherIcons.sun,
                        () {
                      context.read<ThemeProvider>().toggleTheme();
                    },
                  ),
                  _buildMenuItem(
                    context,
                    'Privacy & Security',
                    'Manage your privacy',
                    FeatherIcons.shield,
                        () {},
                  ),
                  _buildMenuItem(
                    context,
                    'Help & Support',
                    'Get help',
                    FeatherIcons.helpCircle,
                        () {},
                  ),
                  _buildMenuItem(
                    context,
                    'About',
                    'App version 1.0.0',
                    FeatherIcons.info,
                        () {},
                  ),
                  const SizedBox(height: AppDimensions.md),
                  _buildMenuItem(
                    context,
                    'Logout',
                    'Sign out of your account',
                    FeatherIcons.logOut,
                        () {
                      _showLogoutDialog(context);
                    },
                    isDestructive: true,
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: AppDimensions.xl),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
      BuildContext context,
      String value,
      String label,
      IconData icon,
      bool isDark,
      ) {
    final theme = Theme.of(context);

    return CustomCard(
      padding: const EdgeInsets.all(AppDimensions.md),
      child: Column(
        children: [
          Icon(
            icon,
            color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
            size: 24,
          ),
          const SizedBox(height: AppDimensions.sm),
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
      BuildContext context,
      String title,
      String subtitle,
      IconData icon,
      VoidCallback onTap, {
        bool isDestructive = false,
      }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomCard(
      onTap: onTap,
      margin: const EdgeInsets.only(bottom: AppDimensions.sm),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppDimensions.sm + 4),
            decoration: BoxDecoration(
              color: isDestructive
                  ? AppColors.error.withOpacity(0.1)
                  : (isDark
                  ? AppColors.darkPrimary.withOpacity(0.1)
                  : AppColors.lightPrimary.withOpacity(0.1)),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            ),
            child: Icon(
              icon,
              color: isDestructive
                  ? AppColors.error
                  : (isDark ? AppColors.darkPrimary : AppColors.lightPrimary),
              size: 20,
            ),
          ),
          const SizedBox(width: AppDimensions.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isDestructive ? AppColors.error : null,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            FeatherIcons.chevronRight,
            color: isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted,
            size: 20,
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.read<AuthProvider>().logout();
              Navigator.pop(context);
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}