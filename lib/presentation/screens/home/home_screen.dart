import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../providers/theme_provider.dart';
import '../../widgets/home/stream_card.dart';
import '../../widgets/home/stream_filter_chips.dart';
import '../../widgets/common/custom_avatar.dart';
import '../../widgets/common/custom_badge.dart';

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
                  return StreamCard(
                    streamId: 'stream_$index',
                    thumbnailUrl: 'https://picsum.photos/seed/$index/400/600',
                    userAvatarUrl: 'https://i.pravatar.cc/150?img=$index',
                    userName: _getDemoUserName(index),
                    viewerCount: _getDemoViewerCount(index),
                    isLive: true,
                    countryCode: _getDemoCountryCode(index),
                    roomType: index % 2 == 0 ? 'Video Room' : 'Audio Room',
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
}