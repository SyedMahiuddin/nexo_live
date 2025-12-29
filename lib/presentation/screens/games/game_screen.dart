
import 'dart:ui';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/game_model.dart';
import '../../../data/models/user_model.dart';
import '../../../providers/theme_provider.dart';
import '../../widgets/common/custom_avatar.dart';

class GamesScreen extends StatefulWidget {
const GamesScreen({super.key});

@override
State<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends State<GamesScreen>
with TickerProviderStateMixin {
String _selectedCategory = 'All';
late AnimationController _glowController;
late Animation<double> _glowAnimation;
late AnimationController _spinController;

@override
void initState() {
super.initState();
_glowController = AnimationController(
duration: const Duration(milliseconds: 3000),
vsync: this,
)..repeat(reverse: true);

_glowAnimation = Tween<double>(begin: 0.3, end: 0.7).animate(
CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
);

_spinController = AnimationController(
duration: const Duration(seconds: 3),
vsync: this,
);
}

@override
void dispose() {
_glowController.dispose();
_spinController.dispose();
super.dispose();
}

@override
Widget build(BuildContext context) {
final theme = Theme.of(context);
final isDark = theme.brightness == Brightness.dark;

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
),
),
child: Stack(
children: [
// Ambient effects
if (isDark) _buildAmbientEffects(),

// Main content
SafeArea(
bottom: false,
child: CustomScrollView(
physics: const BouncingScrollPhysics(),
slivers: [
// App Bar
SliverToBoxAdapter(child: _buildAppBar(isDark)),

// User Balance Card
SliverToBoxAdapter(child: _buildBalanceCard(isDark)),

// Featured Games Banner
SliverToBoxAdapter(child: _buildFeaturedBanner(isDark)),

// Daily Rewards Section
SliverToBoxAdapter(child: _buildDailyRewards(isDark)),

// Category Tabs
SliverToBoxAdapter(child: _buildCategoryTabs(isDark)),

// Section Title
SliverToBoxAdapter(child: _buildSectionTitle('All Games', isDark)),



// Active Players Section
SliverToBoxAdapter(child: _buildActivePlayersSection(isDark)),

// Leaderboard Section
SliverToBoxAdapter(child: _buildLeaderboardSection(isDark)),

// Recent Winners Section
SliverToBoxAdapter(child: _buildRecentWinnersSection(isDark)),

// Bottom spacing
const SliverToBoxAdapter(child: SizedBox(height: 120)),
],
),
),
],
),
),
);
}

Widget _buildAmbientEffects() {
return Stack(
children: [
// Gold glow top right
Positioned(
top: -80,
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
const Color(0xFFFFD700).withOpacity(_glowAnimation.value * 0.25),
Colors.transparent,
],
),
),
);
},
),
),

// Pink glow left
Positioned(
top: 300,
left: -150,
child: AnimatedBuilder(
animation: _glowAnimation,
builder: (context, child) {
return Container(
width: 400,
height: 400,
decoration: BoxDecoration(
shape: BoxShape.circle,
gradient: RadialGradient(
colors: [
const Color(0xFFFF1B8D).withOpacity(_glowAnimation.value * 0.2),
Colors.transparent,
],
),
),
);
},
),
),

// Blue glow bottom right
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
Colors.transparent,
],
),
),
);
},
),
),

// Purple glow center
Positioned(
top: 500,
left: 100,
child: AnimatedBuilder(
animation: _glowAnimation,
builder: (context, child) {
return Container(
width: 200,
height: 200,
decoration: BoxDecoration(
shape: BoxShape.circle,
gradient: RadialGradient(
colors: [
const Color(0xFF9C27B0).withOpacity(_glowAnimation.value * 0.15),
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

Widget _buildAppBar(bool isDark) {
return Padding(
padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
child: Row(
children: [
// Back button
GestureDetector(
onTap: () => Navigator.pop(context),
child: ClipRRect(
borderRadius: BorderRadius.circular(14),
child: BackdropFilter(
filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
child: Container(
width: 44,
height: 44,
decoration: BoxDecoration(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.05),
borderRadius: BorderRadius.circular(14),
border: Border.all(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.08),
),
),
child: Icon(
FeatherIcons.arrowLeft,
color: isDark ? Colors.white : Colors.black,
size: 20,
),
),
),
),
),
const SizedBox(width: 16),

// Title
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
ShaderMask(
shaderCallback: (bounds) => const LinearGradient(
colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
).createShader(bounds),
child: Text(
'Game Zone',
style: TextStyle(
fontSize: 24,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
),
const SizedBox(width: 8),
const Text('🎮', style: TextStyle(fontSize: 22)),
],
),
Text(
'Play & Win with friends',
style: TextStyle(
fontSize: 13,
color: isDark
? Colors.white.withOpacity(0.5)
    : Colors.black.withOpacity(0.5),
),
),
],
),
),

// Theme toggle
_buildAppBarButton(
icon: isDark ? FeatherIcons.sun : FeatherIcons.moon,
isDark: isDark,
onTap: () {
context.read<ThemeProvider>().toggleTheme();
},
),
const SizedBox(width: 12),

// Gifts
_buildAppBarButton(
icon: FeatherIcons.gift,
isDark: isDark,
hasNotification: true,
onTap: () => _showRewardsDialog(isDark),
),
const SizedBox(width: 12),

// Leaderboard
_buildAppBarButton(
icon: FeatherIcons.award,
isDark: isDark,
onTap: () => _showLeaderboardDialog(isDark),
),
],
),
);
}

Widget _buildAppBarButton({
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
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.05),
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
Icon(icon, color: isDark ? Colors.white : Colors.black, size: 20),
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
color: isDark ? const Color(0xFF1A0A2E) : Colors.white,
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

Widget _buildBalanceCard(bool isDark) {
return Container(
margin: const EdgeInsets.all(20),
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
gradient: const LinearGradient(
begin: Alignment.topLeft,
end: Alignment.bottomRight,
colors: [
Color(0xFFFFD700),
Color(0xFFFFA500),
Color(0xFFFF8C00),
],
),
borderRadius: BorderRadius.circular(24),
boxShadow: [
BoxShadow(
color: const Color(0xFFFFD700).withOpacity(0.4),
blurRadius: 25,
offset: const Offset(0, 10),
),
],
),
child: Stack(
children: [
// Decorative pattern
Positioned(
right: -20,
top: -20,
child: Container(
width: 80,
height: 80,
decoration: BoxDecoration(
shape: BoxShape.circle,
color: Colors.white.withOpacity(0.1),
),
),
),
Positioned(
left: -30,
bottom: -30,
child: Container(
width: 60,
height: 60,
decoration: BoxDecoration(
shape: BoxShape.circle,
color: Colors.white.withOpacity(0.1),
),
),
),

Row(
children: [
// Avatar and info
Container(
padding: const EdgeInsets.all(3),
decoration: BoxDecoration(
shape: BoxShape.circle,
color: Colors.white.withOpacity(0.3),
),
child: const CustomAvatar(
imageUrl: 'https://i.pravatar.cc/150?img=68',
name: 'User',
size: AvatarSize.lg,
),
),
const SizedBox(width: 16),

Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text(
'Your Balance',
style: TextStyle(
color: Colors.white70,
fontSize: 13,
),
),
const SizedBox(height: 4),
Row(
children: [
const Text(
'🪙',
style: TextStyle(fontSize: 24),
),
const SizedBox(width: 8),
const Text(
'12,450',
style: TextStyle(
color: Colors.white,
fontSize: 28,
fontWeight: FontWeight.bold,
),
),
],
),
const SizedBox(height: 4),
Row(
children: [
const Text(
'💎',
style: TextStyle(fontSize: 14),
),
const SizedBox(width: 4),
Text(
'520 diamonds',
style: TextStyle(
color: Colors.white.withOpacity(0.9),
fontSize: 12,
),
),
],
),
],
),
),

// Add coins button
GestureDetector(
onTap: () => _showAddCoinsDialog(isDark),
child: Container(
padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(14),
boxShadow: [
BoxShadow(
color: Colors.black.withOpacity(0.1),
blurRadius: 10,
offset: const Offset(0, 4),
),
],
),
child: const Row(
children: [
Icon(
FeatherIcons.plus,
color: Color(0xFFFFA500),
size: 18,
),
SizedBox(width: 6),
Text(
'Add',
style: TextStyle(
color: Color(0xFFFFA500),
fontWeight: FontWeight.bold,
fontSize: 14,
),
),
],
),
),
),
],
),
],
),
);
}

Widget _buildFeaturedBanner(bool isDark) {
return GestureDetector(
onTap: () => _showSpinWheelDialog(isDark),
child: Container(
margin: const EdgeInsets.symmetric(horizontal: 20),
height: 160,
decoration: BoxDecoration(
gradient: const LinearGradient(
begin: Alignment.topLeft,
end: Alignment.bottomRight,
colors: [
Color(0xFFFF1B8D),
Color(0xFF9C27B0),
Color(0xFF6B2D9E),
],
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
// Decorative circles
Positioned(
right: -30,
top: -30,
child: Container(
width: 120,
height: 120,
decoration: BoxDecoration(
shape: BoxShape.circle,
color: Colors.white.withOpacity(0.1),
),
),
),
Positioned(
left: -20,
bottom: -40,
child: Container(
width: 100,
height: 100,
decoration: BoxDecoration(
shape: BoxShape.circle,
color: Colors.white.withOpacity(0.1),
),
),
),

// Sparkles
Positioned(
right: 100,
top: 20,
child: Text(
'✨',
style: TextStyle(
fontSize: 20,
shadows: [
Shadow(
color: Colors.white.withOpacity(0.5),
blurRadius: 10,
),
],
),
),
),
Positioned(
left: 80,
bottom: 30,
child: Text(
'⭐',
style: TextStyle(
fontSize: 16,
shadows: [
Shadow(
color: Colors.white.withOpacity(0.5),
blurRadius: 10,
),
],
),
),
),

// Content
Padding(
padding: const EdgeInsets.all(24),
child: Row(
children: [
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
mainAxisAlignment: MainAxisAlignment.center,
children: [
Container(
padding: const EdgeInsets.symmetric(
horizontal: 10,
vertical: 4,
),
decoration: BoxDecoration(
color: Colors.white.withOpacity(0.2),
borderRadius: BorderRadius.circular(20),
),
child: const Row(
mainAxisSize: MainAxisSize.min,
children: [
Text(
'🔥',
style: TextStyle(fontSize: 12),
),
SizedBox(width: 4),
Text(
'HOT EVENT',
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
const SizedBox(height: 12),
const Text(
'Spin & Win',
style: TextStyle(
color: Colors.white,
fontSize: 28,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 6),
Row(
children: [
Text(
'Win up to ',
style: TextStyle(
color: Colors.white.withOpacity(0.9),
fontSize: 14,
),
),
const Text(
'50,000',
style: TextStyle(
color: Color(0xFFFFD700),
fontSize: 16,
fontWeight: FontWeight.bold,
),
),
Text(
' coins!',
style: TextStyle(
color: Colors.white.withOpacity(0.9),
fontSize: 14,
),
),
],
),
],
),
),
AnimatedBuilder(
animation: _glowAnimation,
builder: (context, child) {
return Container(
width: 90,
height: 90,
decoration: BoxDecoration(
shape: BoxShape.circle,
boxShadow: [
BoxShadow(
color: const Color(0xFFFFD700)
    .withOpacity(_glowAnimation.value * 0.5),
blurRadius: 20,
spreadRadius: 5,
),
],
),
child: const Text(
'🎰',
style: TextStyle(fontSize: 70),
textAlign: TextAlign.center,
),
);
},
),
],
),
),

// Play button overlay
Positioned(
right: 24,
bottom: 20,
child: Container(
padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
boxShadow: [
BoxShadow(
color: Colors.black.withOpacity(0.2),
blurRadius: 10,
),
],
),
child: const Row(
children: [
Icon(
FeatherIcons.play,
color: Color(0xFFFF1B8D),
size: 16,
),
SizedBox(width: 6),
Text(
'SPIN NOW',
style: TextStyle(
color: Color(0xFFFF1B8D),
fontSize: 12,
fontWeight: FontWeight.bold,
),
),
],
),
),
),
],
),
),
);
}

Widget _buildDailyRewards(bool isDark) {
return Container(
margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
gradient: LinearGradient(
begin: Alignment.topLeft,
end: Alignment.bottomRight,
colors: isDark
? [
Colors.white.withOpacity(0.1),
Colors.white.withOpacity(0.05),
]
    : [
Colors.black.withOpacity(0.05),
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
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
Container(
padding: const EdgeInsets.all(10),
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
),
borderRadius: BorderRadius.circular(12),
),
child: const Icon(
FeatherIcons.calendar,
color: Colors.white,
size: 18,
),
),
const SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'Daily Rewards',
style: TextStyle(
fontSize: 16,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
Text(
'Claim your free coins every day!',
style: TextStyle(
fontSize: 12,
color: isDark
? Colors.white.withOpacity(0.5)
    : Colors.black.withOpacity(0.5),
),
),
],
),
),
Container(
padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFF10B981), Color(0xFF059669)],
),
borderRadius: BorderRadius.circular(20),
boxShadow: [
BoxShadow(
color: const Color(0xFF10B981).withOpacity(0.3),
blurRadius: 10,
offset: const Offset(0, 4),
),
],
),
child: const Row(
children: [
Icon(
FeatherIcons.gift,
color: Colors.white,
size: 14,
),
SizedBox(width: 6),
Text(
'Claim',
style: TextStyle(
color: Colors.white,
fontSize: 12,
fontWeight: FontWeight.bold,
),
),
],
),
),
],
),
const SizedBox(height: 16),

// Daily streak
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: List.generate(7, (index) {
final isCompleted = index < 3;
final isToday = index == 3;

return Expanded(
child: Container(
margin: EdgeInsets.only(right: index < 6 ? 8 : 0),
padding: const EdgeInsets.symmetric(vertical: 12),
decoration: BoxDecoration(
gradient: isCompleted
? const LinearGradient(
colors: [Color(0xFF10B981), Color(0xFF059669)],
)
    : isToday
? const LinearGradient(
colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
)
    : null,
color: isCompleted || isToday
? null
    : (isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.05)),
borderRadius: BorderRadius.circular(12),
border: isToday
? Border.all(
color: const Color(0xFFFFD700),
width: 2,
)
    : null,
),
child: Column(
children: [
Text(
'D${index + 1}',
style: TextStyle(
fontSize: 10,
fontWeight: FontWeight.w600,
color: isCompleted || isToday
? Colors.white
    : (isDark
? Colors.white.withOpacity(0.5)
    : Colors.black.withOpacity(0.5)),
),
),
const SizedBox(height: 4),
Text(
isCompleted
? '✓'
    : isToday
? '🎁'
    : '🔒',
style: const TextStyle(fontSize: 14),
),
],
),
),
);
}),
),
],
),
);
}

Widget _buildCategoryTabs(bool isDark) {
final categories = ['All', 'Casual', 'Multiplayer', 'Puzzle', 'Strategy', 'Action'];

return Container(
height: 50,
margin: const EdgeInsets.only(top: 24),
child: ListView.builder(
scrollDirection: Axis.horizontal,
padding: const EdgeInsets.symmetric(horizontal: 20),
itemCount: categories.length,
itemBuilder: (context, index) {
final category = categories[index];
final isSelected = _selectedCategory == category;

return GestureDetector(
onTap: () => setState(() => _selectedCategory = category),
child: AnimatedContainer(
duration: const Duration(milliseconds: 250),
margin: const EdgeInsets.only(right: 12),
padding: const EdgeInsets.symmetric(horizontal: 20),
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
borderRadius: BorderRadius.circular(25),
border: isSelected
? null
    : Border.all(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.1),
),
boxShadow: isSelected
? [
BoxShadow(
color: const Color(0xFFFF1B8D).withOpacity(0.3),
blurRadius: 10,
offset: const Offset(0, 4),
),
]
    : null,
),
child: Center(
child: Text(
category,
style: TextStyle(
color: isSelected
? Colors.white
    : (isDark
? Colors.white.withOpacity(0.7)
    : Colors.black.withOpacity(0.7)),
fontSize: 14,
fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
),
),
),
),
);
},
),
);
}

Widget _buildSectionTitle(String title, bool isDark) {
return Padding(
padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
child: Row(
children: [
Container(
width: 4,
height: 20,
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
),
borderRadius: BorderRadius.circular(2),
),
),
const SizedBox(width: 12),
Text(
title,
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
],
),
);
}

Widget _buildGameCard(GameModel game, bool isDark, int index) {
final gradients = [
const [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
const [Color(0xFF3B82F6), Color(0xFF9333EA)],
const [Color(0xFFFFD700), Color(0xFFFFA500)],
const [Color(0xFF10B981), Color(0xFF059669)],
const [Color(0xFFFF6B4A), Color(0xFFFF8C6B)],
const [Color(0xFF8B5CF6), Color(0xFF6366F1)],
const [Color(0xFFEC4899), Color(0xFFF472B6)],
const [Color(0xFF14B8A6), Color(0xFF0D9488)],
];

final gradient = gradients[index % gradients.length];

return GestureDetector(
onTap: () => _showGameDialog(game, isDark, gradient),
child: Container(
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
borderRadius: BorderRadius.circular(24),
border: Border.all(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.08),
),
),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
// Game Icon with glow
AnimatedBuilder(
animation: _glowAnimation,
builder: (context, child) {
return Container(
width: 80,
height: 80,
decoration: BoxDecoration(
gradient: LinearGradient(colors: gradient),
borderRadius: BorderRadius.circular(24),
boxShadow: [
BoxShadow(
color: gradient[0].withOpacity(0.4),
blurRadius: 20,
offset: const Offset(0, 8),
),
],
),
child: Center(
child: Text(
game.thumbnailUrl,
style: const TextStyle(fontSize: 40),
),
),
);
},
),
const SizedBox(height: 16),

// Game Name
Padding(
padding: const EdgeInsets.symmetric(horizontal: 12),
child: Text(
game.name,
style: TextStyle(
fontSize: 16,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
textAlign: TextAlign.center,
maxLines: 1,
overflow: TextOverflow.ellipsis,
),
),
const SizedBox(height: 4),

// Description
Padding(
padding: const EdgeInsets.symmetric(horizontal: 12),
child: Text(
game.description,
style: TextStyle(
fontSize: 11,
color: isDark
? Colors.white.withOpacity(0.5)
    : Colors.black.withOpacity(0.5),
),
textAlign: TextAlign.center,
maxLines: 1,
overflow: TextOverflow.ellipsis,
),
),
const SizedBox(height: 14),

// Players and Play button
Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Container(
padding: const EdgeInsets.symmetric(
horizontal: 10,
vertical: 5,
),
decoration: BoxDecoration(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.05),
borderRadius: BorderRadius.circular(10),
),
child: Row(
children: [
Icon(
FeatherIcons.users,
size: 11,
color: isDark
? Colors.white.withOpacity(0.6)
    : Colors.black.withOpacity(0.6),
),
const SizedBox(width: 4),
Text(
_formatCount(game.playerCount),
style: TextStyle(
fontSize: 10,
fontWeight: FontWeight.w500,
color: isDark
? Colors.white.withOpacity(0.6)
    : Colors.black.withOpacity(0.6),
),
),
],
),
),
const SizedBox(width: 8),
Container(
padding: const EdgeInsets.symmetric(
horizontal: 14,
vertical: 6,
),
decoration: BoxDecoration(
gradient: LinearGradient(colors: gradient),
borderRadius: BorderRadius.circular(10),
boxShadow: [
BoxShadow(
color: gradient[0].withOpacity(0.3),
blurRadius: 8,
offset: const Offset(0, 3),
),
],
),
child: const Row(
children: [
Icon(
FeatherIcons.play,
color: Colors.white,
size: 12,
),
SizedBox(width: 4),
Text(
'Play',
style: TextStyle(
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
],
),
),
);
}

Widget _buildActivePlayersSection(bool isDark) {
final players = _getMockActivePlayers();

return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Padding(
padding: const EdgeInsets.fromLTRB(20, 32, 20, 16),
child: Row(
children: [
Container(
width: 4,
height: 20,
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFF10B981), Color(0xFF059669)],
),
borderRadius: BorderRadius.circular(2),
),
),
const SizedBox(width: 12),
Text(
'Playing Now',
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
const Spacer(),
Container(
padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
decoration: BoxDecoration(
color: const Color(0xFF10B981).withOpacity(0.2),
borderRadius: BorderRadius.circular(10),
),
child: Row(
children: [
Container(
width: 6,
height: 6,
decoration: const BoxDecoration(
color: Color(0xFF10B981),
shape: BoxShape.circle,
),
),
const SizedBox(width: 6),
Text(
'${players.length} online',
style: const TextStyle(
color: Color(0xFF10B981),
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

SizedBox(
height: 110,
child: ListView.builder(
scrollDirection: Axis.horizontal,
padding: const EdgeInsets.symmetric(horizontal: 20),
itemCount: players.length,
itemBuilder: (context, index) {
return _buildActivePlayerCard(players[index], isDark, index);
},
),
),
],
);
}

Widget _buildActivePlayerCard(UserModel player, bool isDark, int index) {
final games = ['🎲', '🧠', '🎯', '🃏', '🎡', '🎮', '🏆', '⚔️'];
final game = games[index % games.length];

return Container(
width: 90,
margin: const EdgeInsets.only(right: 14),
decoration: BoxDecoration(
gradient: LinearGradient(
begin: Alignment.topLeft,
end: Alignment.bottomRight,
colors: isDark
? [
Colors.white.withOpacity(0.1),
Colors.white.withOpacity(0.05),
]
    : [
Colors.black.withOpacity(0.05),
Colors.black.withOpacity(0.02),
],
),
borderRadius: BorderRadius.circular(16),
border: Border.all(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.08),
),
),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
// Avatar with game badge
Stack(
clipBehavior: Clip.none,
children: [
Container(
padding: const EdgeInsets.all(2),
decoration: const BoxDecoration(
shape: BoxShape.circle,
gradient: LinearGradient(
colors: [Color(0xFF10B981), Color(0xFF059669)],
),
),
child: CustomAvatar(
imageUrl: player.avatar,
name: player.username,
size: AvatarSize.md,
),
),
Positioned(
bottom: -4,
right: -4,
child: Container(
padding: const EdgeInsets.all(4),
decoration: BoxDecoration(
color: isDark
? const Color(0xFF1A0A2E)
    : Colors.white,
shape: BoxShape.circle,
border: Border.all(
color: const Color(0xFF10B981),
width: 2,
),
),
child: Text(
game,
style: const TextStyle(fontSize: 12),
),
),
),
],
),
const SizedBox(height: 10),

// Name
Text(
player.displayName?.split(' ').first ?? player.username,
style: TextStyle(
fontSize: 12,
fontWeight: FontWeight.w600,
color: isDark ? Colors.white : Colors.black,
),
maxLines: 1,
overflow: TextOverflow.ellipsis,
),
],
),
);
}

Widget _buildLeaderboardSection(bool isDark) {
final leaders = _getMockLeaders();

return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Padding(
padding: const EdgeInsets.fromLTRB(20, 32, 20, 16),
child: Row(
children: [
Container(
width: 4,
height: 20,
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
),
borderRadius: BorderRadius.circular(2),
),
),
const SizedBox(width: 12),
Text(
'Top Players',
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
const Spacer(),
GestureDetector(
onTap: () => _showLeaderboardDialog(isDark),
child: Text(
'View All',
style: TextStyle(
color: isDark
? const Color(0xFFFF1B8D)
    : const Color(0xFF9C27B0),
fontSize: 13,
fontWeight: FontWeight.w600,
),
),
),
],
),
),

Container(
margin: const EdgeInsets.symmetric(horizontal: 20),
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
gradient: LinearGradient(
begin: Alignment.topLeft,
end: Alignment.bottomRight,
colors: isDark
? [
Colors.white.withOpacity(0.1),
Colors.white.withOpacity(0.05),
]
    : [
Colors.black.withOpacity(0.05),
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
children: List.generate(leaders.length, (index) {
final leader = leaders[index];
final medals = ['🥇', '🥈', '🥉'];

return Container(
padding: const EdgeInsets.symmetric(vertical: 12),
decoration: BoxDecoration(
border: index < leaders.length - 1
? Border(
bottom: BorderSide(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.1),
),
)
    : null,
),
child: Row(
children: [
// Rank
SizedBox(
width: 30,
child: Text(
medals[index],
style: const TextStyle(fontSize: 20),
),
),
const SizedBox(width: 12),

// Avatar
Container(
padding: const EdgeInsets.all(2),
decoration: BoxDecoration(
shape: BoxShape.circle,
gradient: index == 0
? const LinearGradient(
colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
)
    : index == 1
? const LinearGradient(
colors: [Color(0xFFC0C0C0), Color(0xFF9CA3AF)],
)
    : const LinearGradient(
colors: [Color(0xFFCD7F32), Color(0xFFB8860B)],
),
),
child: CustomAvatar(
imageUrl: leader.avatar,
name: leader.username,
size: AvatarSize.sm,
),
),
const SizedBox(width: 12),

// Name
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
leader.displayName ?? leader.username,
style: TextStyle(
fontSize: 14,
fontWeight: FontWeight.w600,
color: isDark ? Colors.white : Colors.black,
),
),
Text(
'Level ${leader.level}',
style: TextStyle(
fontSize: 11,
color: isDark
? Colors.white.withOpacity(0.5)
    : Colors.black.withOpacity(0.5),
),
),
],
),
),

// Score
Column(
crossAxisAlignment: CrossAxisAlignment.end,
children: [
Row(
children: [
const Text('🪙', style: TextStyle(fontSize: 14)),
const SizedBox(width: 4),
Text(
_formatCount(leader.coins),
style: TextStyle(
fontSize: 14,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
],
),
Text(
'coins',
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
);
}),
),
),
],
);
}

Widget _buildRecentWinnersSection(bool isDark) {
return Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Padding(
padding: const EdgeInsets.fromLTRB(20, 32, 20, 16),
child: Row(
children: [
Container(
width: 4,
height: 20,
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFFFF1B8D), Color(0xFF9C27B0)],
),
borderRadius: BorderRadius.circular(2),
),
),
const SizedBox(width: 12),
Text(
'Recent Winners',
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
const SizedBox(width: 8),
const Text('🎊', style: TextStyle(fontSize: 18)),
],
),
),

SizedBox(
height: 130,
child: ListView.builder(
scrollDirection: Axis.horizontal,
padding: const EdgeInsets.symmetric(horizontal: 20),
itemCount: 6,
itemBuilder: (context, index) {
return _buildWinnerCard(isDark, index);
},
),
),
],
);
}

Widget _buildWinnerCard(bool isDark, int index) {
final prizes = ['10,000', '5,000', '2,500', '1,000', '500', '250'];
final games = ['🎰', '🎲', '🃏', '🎯', '🧠', '🎡'];
final names = ['Alex', 'Maria', 'John', 'Emma', 'David', 'Sofia'];

return Container(
width: 130,
margin: const EdgeInsets.only(right: 14),
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
gradient: LinearGradient(
begin: Alignment.topLeft,
end: Alignment.bottomRight,
colors: isDark
? [
const Color(0xFFFFD700).withOpacity(0.15),
const Color(0xFFFFA500).withOpacity(0.08),
]
    : [
const Color(0xFFFFD700).withOpacity(0.1),
const Color(0xFFFFA500).withOpacity(0.05),
],
),
borderRadius: BorderRadius.circular(16),
border: Border.all(
color: const Color(0xFFFFD700).withOpacity(0.3),
),
),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
games[index],
style: const TextStyle(fontSize: 30),
),
const SizedBox(height: 8),
Text(
names[index],
style: TextStyle(
fontSize: 13,
fontWeight: FontWeight.w600,
color: isDark ? Colors.white : Colors.black,
),
),
Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
const Text('🪙', style: TextStyle(fontSize: 12)),
const SizedBox(width: 4),
Text(
prizes[index],
style: const TextStyle(
color: Color(0xFFFFD700),
fontSize: 14,
fontWeight: FontWeight.bold,
),
),
],
),
],
),
);
}

// Dialog Methods
void _showGameDialog(GameModel game, bool isDark, List<Color> gradient) {
showModalBottomSheet(
context: context,
backgroundColor: Colors.transparent,
isScrollControlled: true,
builder: (context) => Container(
height: MediaQuery.of(context).size.height * 0.6,
decoration: BoxDecoration(
color: isDark ? const Color(0xFF1A0A2E) : Colors.white,
borderRadius: const BorderRadius.only(
topLeft: Radius.circular(30),
topRight: Radius.circular(30),
),
),
child: Column(
children: [
const SizedBox(height: 12),
Container(
width: 40,
height: 4,
decoration: BoxDecoration(
color: isDark
? Colors.white.withOpacity(0.3)
    : Colors.black.withOpacity(0.2),
borderRadius: BorderRadius.circular(2),
),
),
const SizedBox(height: 30),

// Game icon
Container(
width: 100,
height: 100,
decoration: BoxDecoration(
gradient: LinearGradient(colors: gradient),
borderRadius: BorderRadius.circular(30),
boxShadow: [
BoxShadow(
color: gradient[0].withOpacity(0.4),
blurRadius: 25,
offset: const Offset(0, 10),
),
],
),
child: Center(
child: Text(
game.thumbnailUrl,
style: const TextStyle(fontSize: 50),
),
),
),
const SizedBox(height: 24),

// Game name
Text(
game.name,
style: TextStyle(
fontSize: 28,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
const SizedBox(height: 8),
Text(
game.description,
style: TextStyle(
fontSize: 14,
color: isDark
? Colors.white.withOpacity(0.6)
    : Colors.black.withOpacity(0.6),
),
),
const SizedBox(height: 24),

// Stats
Padding(
padding: const EdgeInsets.symmetric(horizontal: 40),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceEvenly,
children: [
_buildGameStat('Players', '${game.playerCount}+', isDark),
Container(
width: 1,
height: 40,
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.1),
),
_buildGameStat('Rating', '4.8 ⭐', isDark),
Container(
width: 1,
height: 40,
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.1),
),
_buildGameStat('Win Rate', '45%', isDark),
],
),
),
const Spacer(),

// Play button
Padding(
padding: const EdgeInsets.all(20),
child: GestureDetector(
onTap: () {
Navigator.pop(context);
_showPlayingGameDialog(game, isDark, gradient);
},
child: Container(
width: double.infinity,
padding: const EdgeInsets.symmetric(vertical: 18),
decoration: BoxDecoration(
gradient: LinearGradient(colors: gradient),
borderRadius: BorderRadius.circular(16),
boxShadow: [
BoxShadow(
color: gradient[0].withOpacity(0.4),
blurRadius: 20,
offset: const Offset(0, 8),
),
],
),
child: const Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Icon(
FeatherIcons.play,
color: Colors.white,
size: 22,
),
SizedBox(width: 12),
Text(
'Play Now',
style: TextStyle(
color: Colors.white,
fontSize: 18,
fontWeight: FontWeight.bold,
),
),
],
),
),
),
),
SizedBox(height: MediaQuery.of(context).padding.bottom),
],
),
),
);
}

Widget _buildGameStat(String label, String value, bool isDark) {
return Column(
children: [
Text(
value,
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
const SizedBox(height: 4),
Text(
label,
style: TextStyle(
fontSize: 12,
color: isDark
? Colors.white.withOpacity(0.5)
    : Colors.black.withOpacity(0.5),
),
),
],
);
}

void _showPlayingGameDialog(GameModel game, bool isDark, List<Color> gradient) {
showDialog(
context: context,
barrierDismissible: false,
builder: (context) => Dialog(
backgroundColor: Colors.transparent,
child: Container(
padding: const EdgeInsets.all(24),
decoration: BoxDecoration(
color: isDark ? const Color(0xFF1A0A2E) : Colors.white,
borderRadius: BorderRadius.circular(24),
),
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
Text(
game.thumbnailUrl,
style: const TextStyle(fontSize: 60),
),
const SizedBox(height: 20),
Text(
'Finding players...',
style: TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
const SizedBox(height: 20),
SizedBox(
width: 40,
height: 40,
child: CircularProgressIndicator(
valueColor: AlwaysStoppedAnimation<Color>(gradient[0]),
strokeWidth: 3,
),
),
const SizedBox(height: 20),
Text(
'3 players joined...',
style: TextStyle(
fontSize: 14,
color: isDark
? Colors.white.withOpacity(0.6)
    : Colors.black.withOpacity(0.6),
),
),
const SizedBox(height: 24),
GestureDetector(
onTap: () => Navigator.pop(context),
child: Container(
padding: const EdgeInsets.symmetric(
horizontal: 24,
vertical: 12,
),
decoration: BoxDecoration(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.05),
borderRadius: BorderRadius.circular(12),
),
child: Text(
'Cancel',
style: TextStyle(
color: isDark ? Colors.white : Colors.black,
fontWeight: FontWeight.w600,
),
),
),
),
],
),
),
),
);

// Auto close after 3 seconds (simulating game start)
Future.delayed(const Duration(seconds: 3), () {
if (mounted && Navigator.canPop(context)) {
Navigator.pop(context);
_showGameResultDialog(game, isDark, gradient);
}
});
}

void _showGameResultDialog(GameModel game, bool isDark, List<Color> gradient) {
final random = Random();
final won = random.nextBool();
final coins = won ? random.nextInt(500) + 100 : 0;

showDialog(
context: context,
builder: (context) => Dialog(
backgroundColor: Colors.transparent,
child: Container(
padding: const EdgeInsets.all(24),
decoration: BoxDecoration(
color: isDark ? const Color(0xFF1A0A2E) : Colors.white,
borderRadius: BorderRadius.circular(24),
),
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
Text(
won ? '🎉' : '😢',
style: const TextStyle(fontSize: 60),
),
const SizedBox(height: 20),
Text(
won ? 'You Won!' : 'Better Luck Next Time!',
style: TextStyle(
fontSize: 24,
fontWeight: FontWeight.bold,
color: won
? const Color(0xFFFFD700)
    : (isDark ? Colors.white : Colors.black),
),
),
if (won) ...[
const SizedBox(height: 16),
Container(
padding: const EdgeInsets.symmetric(
horizontal: 20,
vertical: 12,
),
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
),
borderRadius: BorderRadius.circular(12),
),
child: Row(
mainAxisSize: MainAxisSize.min,
children: [
const Text('🪙', style: TextStyle(fontSize: 20)),
const SizedBox(width: 8),
Text(
'+$coins',
style: const TextStyle(
color: Colors.white,
fontSize: 24,
fontWeight: FontWeight.bold,
),
),
],
),
),
],
const SizedBox(height: 24),
Row(
children: [
Expanded(
child: GestureDetector(
onTap: () => Navigator.pop(context),
child: Container(
padding: const EdgeInsets.symmetric(vertical: 14),
decoration: BoxDecoration(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.05),
borderRadius: BorderRadius.circular(12),
),
child: Center(
child: Text(
'Close',
style: TextStyle(
color: isDark ? Colors.white : Colors.black,
fontWeight: FontWeight.w600,
),
),
),
),
),
),
const SizedBox(width: 12),
Expanded(
child: GestureDetector(
onTap: () {
Navigator.pop(context);
_showPlayingGameDialog(game, isDark, gradient);
},
child: Container(
padding: const EdgeInsets.symmetric(vertical: 14),
decoration: BoxDecoration(
gradient: LinearGradient(colors: gradient),
borderRadius: BorderRadius.circular(12),
),
child: const Center(
child: Text(
'Play Again',
style: TextStyle(
color: Colors.white,
fontWeight: FontWeight.w600,
),
),
),
),
),
),
],
),
],
),
),
),
);
}

void _showSpinWheelDialog(bool isDark) {
showModalBottomSheet(
context: context,
backgroundColor: Colors.transparent,
isScrollControlled: true,
builder: (context) => Container(
height: MediaQuery.of(context).size.height * 0.7,
decoration: BoxDecoration(
gradient: const LinearGradient(
begin: Alignment.topCenter,
end: Alignment.bottomCenter,
colors: [
Color(0xFF6B2D9E),
Color(0xFF1A0A2E),
],
),
borderRadius: const BorderRadius.only(
topLeft: Radius.circular(30),
topRight: Radius.circular(30),
),
),
child: Column(
children: [
const SizedBox(height: 12),
Container(
width: 40,
height: 4,
decoration: BoxDecoration(
color: Colors.white.withOpacity(0.3),
borderRadius: BorderRadius.circular(2),
),
),
const SizedBox(height: 30),
const Text(
'🎰 Spin & Win',
style: TextStyle(
fontSize: 28,
fontWeight: FontWeight.bold,
color: Colors.white,
),
),
const SizedBox(height: 8),
Text(
'Try your luck!',
style: TextStyle(
fontSize: 14,
color: Colors.white.withOpacity(0.7),
),
),
const Spacer(),
const Text(
'🎡',
style: TextStyle(fontSize: 150),
),
const Spacer(),
Padding(
padding: const EdgeInsets.all(20),
child: GestureDetector(
onTap: () {
Navigator.pop(context);
_showSpinResultDialog(isDark);
},
child: Container(
width: double.infinity,
padding: const EdgeInsets.symmetric(vertical: 18),
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
),
borderRadius: BorderRadius.circular(16),
boxShadow: [
BoxShadow(
color: const Color(0xFFFFD700).withOpacity(0.4),
blurRadius: 20,
offset: const Offset(0, 8),
),
],
),
child: const Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
'SPIN',
style: TextStyle(
color: Colors.white,
fontSize: 20,
fontWeight: FontWeight.bold,
letterSpacing: 2,
),
),
SizedBox(width: 8),
Text('🎲', style: TextStyle(fontSize: 24)),
],
),
),
),
),
Text(
'Cost: 100 coins',
style: TextStyle(
fontSize: 12,
color: Colors.white.withOpacity(0.5),
),
),
SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
],
),
),
);
}

void _showSpinResultDialog(bool isDark) {
final random = Random();
final prizes = [100, 250, 500, 1000, 2500, 5000, 10000];
final prize = prizes[random.nextInt(prizes.length)];

showDialog(
context: context,
builder: (context) => Dialog(
backgroundColor: Colors.transparent,
child: Container(
padding: const EdgeInsets.all(24),
decoration: BoxDecoration(
color: isDark ? const Color(0xFF1A0A2E) : Colors.white,
borderRadius: BorderRadius.circular(24),
),
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
const Text('🎊', style: TextStyle(fontSize: 60)),
const SizedBox(height: 20),
const Text(
'Congratulations!',
style: TextStyle(
fontSize: 24,
fontWeight: FontWeight.bold,
color: Color(0xFFFFD700),
),
),
const SizedBox(height: 16),
Container(
padding: const EdgeInsets.symmetric(
horizontal: 24,
vertical: 16,
),
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
),
borderRadius: BorderRadius.circular(16),
),
child: Row(
mainAxisSize: MainAxisSize.min,
children: [
const Text('🪙', style: TextStyle(fontSize: 28)),
const SizedBox(width: 12),
Text(
'+$prize',
style: const TextStyle(
color: Colors.white,
fontSize: 32,
fontWeight: FontWeight.bold,
),
),
],
),
),
const SizedBox(height: 24),
GestureDetector(
onTap: () => Navigator.pop(context),
child: Container(
width: double.infinity,
padding: const EdgeInsets.symmetric(vertical: 14),
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
),
borderRadius: BorderRadius.circular(12),
),
child: const Center(
child: Text(
'Claim Reward',
style: TextStyle(
color: Colors.white,
fontWeight: FontWeight.bold,
fontSize: 16,
),
),
),
),
),
],
),
),
),
);
}

void _showAddCoinsDialog(bool isDark) {
showModalBottomSheet(
context: context,
backgroundColor: Colors.transparent,
builder: (context) => Container(
padding: const EdgeInsets.all(24),
decoration: BoxDecoration(
color: isDark ? const Color(0xFF1A0A2E) : Colors.white,
borderRadius: const BorderRadius.only(
topLeft: Radius.circular(30),
topRight: Radius.circular(30),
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
    : Colors.black.withOpacity(0.2),
borderRadius: BorderRadius.circular(2),
),
),
const SizedBox(height: 24),
Text(
'Get More Coins',
style: TextStyle(
fontSize: 22,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
const SizedBox(height: 24),
_buildCoinPackage('500', '\$0.99', isDark),
_buildCoinPackage('1,500', '\$2.99', isDark, isBestValue: true),
_buildCoinPackage('5,000', '\$9.99', isDark),
_buildCoinPackage('15,000', '\$24.99', isDark),
SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
],
),
),
);
}

Widget _buildCoinPackage(String coins, String price, bool isDark,
{bool isBestValue = false}) {
return Container(
margin: const EdgeInsets.only(bottom: 12),
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
gradient: isBestValue
? LinearGradient(
colors: [
const Color(0xFFFFD700).withOpacity(0.2),
const Color(0xFFFFA500).withOpacity(0.1),
],
)
    : null,
color: isBestValue
? null
    : (isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.05)),
borderRadius: BorderRadius.circular(16),
border: isBestValue
? Border.all(color: const Color(0xFFFFD700), width: 2)
    : null,
),
child: Row(
children: [
const Text('🪙', style: TextStyle(fontSize: 28)),
const SizedBox(width: 12),
Text(
coins,
style: TextStyle(
fontSize: 20,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
if (isBestValue) ...[
const SizedBox(width: 12),
Container(
padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
),
borderRadius: BorderRadius.circular(8),
),
child: const Text(
'BEST VALUE',
style: TextStyle(
color: Colors.white,
fontSize: 10,
fontWeight: FontWeight.bold,
),
),
),
],]

));
}

void _showRewardsDialog(bool isDark) {
showModalBottomSheet(
context: context,
backgroundColor: Colors.transparent,
isScrollControlled: true,
builder: (context) => Container(
height: MediaQuery.of(context).size.height * 0.7,
decoration: BoxDecoration(
color: isDark ? const Color(0xFF1A0A2E) : Colors.white,
borderRadius: const BorderRadius.only(
topLeft: Radius.circular(30),
topRight: Radius.circular(30),
),
),
child: Column(
children: [
const SizedBox(height: 12),
Container(
width: 40,
height: 4,
decoration: BoxDecoration(
color: isDark
? Colors.white.withOpacity(0.3)
    : Colors.black.withOpacity(0.2),
borderRadius: BorderRadius.circular(2),
),
),
const SizedBox(height: 24),
const Text(
'🎁 Daily Rewards',
style: TextStyle(
fontSize: 24,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 8),
Text(
'Collect rewards every day!',
style: TextStyle(
fontSize: 14,
color: isDark
? Colors.white.withOpacity(0.6)
    : Colors.black.withOpacity(0.6),
),
),
const SizedBox(height: 32),
Expanded(
child: GridView.builder(
padding: const EdgeInsets.symmetric(horizontal: 24),
gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
crossAxisCount: 4,
mainAxisSpacing: 12,
crossAxisSpacing: 12,
childAspectRatio: 0.8,
),
itemCount: 28,
itemBuilder: (context, index) {
final isCompleted = index < 3;
final isToday = index == 3;
final rewards = [50, 75, 100, 150, 200, 300, 500];
final reward = rewards[index % 7];

return Container(
decoration: BoxDecoration(
gradient: isCompleted
? const LinearGradient(
colors: [Color(0xFF10B981), Color(0xFF059669)],
)
    : isToday
? const LinearGradient(
colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
)
    : null,
color: isCompleted || isToday
? null
    : (isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.05)),
borderRadius: BorderRadius.circular(12),
border: isToday
? Border.all(
color: const Color(0xFFFFD700),
width: 2,
)
    : null,
),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
'Day ${index + 1}',
style: TextStyle(
fontSize: 9,
fontWeight: FontWeight.w600,
color: isCompleted || isToday
? Colors.white
    : (isDark
? Colors.white.withOpacity(0.5)
    : Colors.black.withOpacity(0.5)),
),
),
const SizedBox(height: 4),
Text(
isCompleted ? '✓' : '🪙',
style: const TextStyle(fontSize: 16),
),
const SizedBox(height: 2),
Text(
'$reward',
style: TextStyle(
fontSize: 10,
fontWeight: FontWeight.bold,
color: isCompleted || isToday
? Colors.white
    : (isDark
? Colors.white.withOpacity(0.7)
    : Colors.black.withOpacity(0.7)),
),
),
],
),
);
},
),
),
Padding(
padding: const EdgeInsets.all(24),
child: GestureDetector(
onTap: () {
Navigator.pop(context);
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: const Row(
children: [
Text('🎉 '),
Text('You claimed 150 coins!'),
],
),
backgroundColor: const Color(0xFF10B981),
behavior: SnackBarBehavior.floating,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(12),
),
),
);
},
child: Container(
width: double.infinity,
padding: const EdgeInsets.symmetric(vertical: 16),
decoration: BoxDecoration(
gradient: const LinearGradient(
colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
),
borderRadius: BorderRadius.circular(16),
boxShadow: [
BoxShadow(
color: const Color(0xFFFFD700).withOpacity(0.4),
blurRadius: 15,
offset: const Offset(0, 6),
),
],
),
child: const Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Icon(
FeatherIcons.gift,
color: Colors.white,
size: 20,
),
SizedBox(width: 10),
Text(
'Claim Today\'s Reward',
style: TextStyle(
color: Colors.white,
fontSize: 16,
fontWeight: FontWeight.bold,
),
),
],
),
),
),
),
SizedBox(height: MediaQuery.of(context).padding.bottom),
],
),
),
);
}

void _showLeaderboardDialog(bool isDark) {
final leaders = _getMockLeadersExtended();

showModalBottomSheet(
context: context,
backgroundColor: Colors.transparent,
isScrollControlled: true,
builder: (context) => Container(
height: MediaQuery.of(context).size.height * 0.85,
decoration: BoxDecoration(
color: isDark ? const Color(0xFF1A0A2E) : Colors.white,
borderRadius: const BorderRadius.only(
topLeft: Radius.circular(30),
topRight: Radius.circular(30),
),
),
child: Column(
children: [
const SizedBox(height: 12),
Container(
width: 40,
height: 4,
decoration: BoxDecoration(
color: isDark
? Colors.white.withOpacity(0.3)
    : Colors.black.withOpacity(0.2),
borderRadius: BorderRadius.circular(2),
),
),
const SizedBox(height: 24),
Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
const Text(
'🏆 Leaderboard',
style: TextStyle(
fontSize: 24,
fontWeight: FontWeight.bold,
),
),
],
),
const SizedBox(height: 8),
Text(
'This Week\'s Top Players',
style: TextStyle(
fontSize: 14,
color: isDark
? Colors.white.withOpacity(0.6)
    : Colors.black.withOpacity(0.6),
),
),
const SizedBox(height: 24),

// Top 3 podium
Container(
padding: const EdgeInsets.symmetric(horizontal: 24),
child: Row(
mainAxisAlignment: MainAxisAlignment.center,
crossAxisAlignment: CrossAxisAlignment.end,
children: [
// Second place
_buildPodiumItem(leaders[1], 2, isDark, 80),
const SizedBox(width: 16),
// First place
_buildPodiumItem(leaders[0], 1, isDark, 100),
const SizedBox(width: 16),
// Third place
_buildPodiumItem(leaders[2], 3, isDark, 60),
],
),
),
const SizedBox(height: 24),

// Rest of leaderboard
Expanded(
child: ListView.builder(
padding: const EdgeInsets.symmetric(horizontal: 24),
itemCount: leaders.length - 3,
itemBuilder: (context, index) {
final leader = leaders[index + 3];
return Container(
margin: const EdgeInsets.only(bottom: 12),
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.05),
borderRadius: BorderRadius.circular(16),
),
child: Row(
children: [
Container(
width: 32,
height: 32,
decoration: BoxDecoration(
color: isDark
? Colors.white.withOpacity(0.1)
    : Colors.black.withOpacity(0.05),
borderRadius: BorderRadius.circular(8),
),
child: Center(
child: Text(
'#${index + 4}',
style: TextStyle(
fontSize: 12,
fontWeight: FontWeight.bold,
color: isDark
? Colors.white.withOpacity(0.7)
    : Colors.black.withOpacity(0.7),
),
),
),
),
const SizedBox(width: 12),
CustomAvatar(
imageUrl: leader.avatar,
name: leader.username,
size: AvatarSize.sm,
),
const SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
leader.displayName ?? leader.username,
style: TextStyle(
fontSize: 14,
fontWeight: FontWeight.w600,
color: isDark ? Colors.white : Colors.black,
),
),
Text(
'Level ${leader.level}',
style: TextStyle(
fontSize: 11,
color: isDark
? Colors.white.withOpacity(0.5)
    : Colors.black.withOpacity(0.5),
),
),
],
),
),
Row(
children: [
const Text('🪙', style: TextStyle(fontSize: 14)),
const SizedBox(width: 4),
Text(
_formatCount(leader.coins),
style: TextStyle(
fontSize: 14,
fontWeight: FontWeight.bold,
color: isDark ? Colors.white : Colors.black,
),
),
],
),
],
),
);
},
),
),
SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
],
),
),
);
}

Widget _buildPodiumItem(UserModel user, int rank, bool isDark, double height) {
final medals = ['', '🥇', '🥈', '🥉'];
final gradients = [
const [Color(0xFFFFD700), Color(0xFFFFA500)], // Gold
const [Color(0xFFFFD700), Color(0xFFFFA500)], // Gold
const [Color(0xFFC0C0C0), Color(0xFF9CA3AF)], // Silver
const [Color(0xFFCD7F32), Color(0xFFB8860B)], // Bronze
];

return Column(
mainAxisSize: MainAxisSize.min,
children: [
Text(
medals[rank],
style: const TextStyle(fontSize: 32),
),
const SizedBox(height: 8),
Container(
padding: const EdgeInsets.all(3),
decoration: BoxDecoration(
shape: BoxShape.circle,
gradient: LinearGradient(colors: gradients[rank]),
),
child: CustomAvatar(
imageUrl: user.avatar,
name: user.username,
size: rank == 1 ? AvatarSize.lg : AvatarSize.md,
),
),
const SizedBox(height: 8),
Text(
user.displayName?.split(' ').first ?? user.username,
style: TextStyle(
fontSize: 12,
fontWeight: FontWeight.w600,
color: isDark ? Colors.white : Colors.black,
),
),
const SizedBox(height: 4),
Row(
mainAxisSize: MainAxisSize.min,
children: [
const Text('🪙', style: TextStyle(fontSize: 10)),
const SizedBox(width: 2),
Text(
_formatCount(user.coins),
style: TextStyle(
fontSize: 11,
fontWeight: FontWeight.bold,
color: gradients[rank][0],
),
),
],
),
const SizedBox(height: 8),
Container(
width: 70,
height: height,
decoration: BoxDecoration(
gradient: LinearGradient(
begin: Alignment.topCenter,
end: Alignment.bottomCenter,
colors: [
gradients[rank][0].withOpacity(0.8),
gradients[rank][1].withOpacity(0.4),
],
),
borderRadius: const BorderRadius.only(
topLeft: Radius.circular(12),
topRight: Radius.circular(12),
),
),
child: Center(
child: Text(
'#$rank',
style: const TextStyle(
color: Colors.white,
fontSize: 20,
fontWeight: FontWeight.bold,
),
),
),
),
],
);
}

// Helper Methods
String _formatCount(int count) {
if (count >= 1000000) {
return '${(count / 1000000).toStringAsFixed(1)}M';
} else if (count >= 1000) {
return '${(count / 1000).toStringAsFixed(1)}K';
}
return count.toString();
}



List<UserModel> _getMockActivePlayers() {
return [
UserModel(
id: '1',
username: 'alex_pro',
email: 'alex@test.com',
avatar: 'https://i.pravatar.cc/150?img=1',
displayName: 'Alex Johnson',
level: 25,
coins: 15000,
createdAt: DateTime.now(),
),
UserModel(
id: '2',
username: 'maria_star',
email: 'maria@test.com',
avatar: 'https://i.pravatar.cc/150?img=5',
displayName: 'Maria Garcia',
level: 32,
coins: 28000,
createdAt: DateTime.now(),
),
UserModel(
id: '3',
username: 'john_gamer',
email: 'john@test.com',
avatar: 'https://i.pravatar.cc/150?img=3',
displayName: 'John Smith',
level: 18,
coins: 9500,
createdAt: DateTime.now(),
),
UserModel(
id: '4',
username: 'emma_win',
email: 'emma@test.com',
avatar: 'https://i.pravatar.cc/150?img=9',
displayName: 'Emma Wilson',
level: 41,
coins: 52000,
createdAt: DateTime.now(),
),
UserModel(
id: '5',
username: 'david_king',
email: 'david@test.com',
avatar: 'https://i.pravatar.cc/150?img=11',
displayName: 'David Brown',
level: 29,
coins: 21000,
createdAt: DateTime.now(),
),
UserModel(
id: '6',
username: 'sofia_lucky',
email: 'sofia@test.com',
avatar: 'https://i.pravatar.cc/150?img=20',
displayName: 'Sofia Martinez',
level: 36,
coins: 38000,
createdAt: DateTime.now(),
),
UserModel(
id: '7',
username: 'mike_thunder',
email: 'mike@test.com',
avatar: 'https://i.pravatar.cc/150?img=12',
displayName: 'Mike Thunder',
level: 22,
coins: 12500,
createdAt: DateTime.now(),
),
UserModel(
id: '8',
username: 'lisa_queen',
email: 'lisa@test.com',
avatar: 'https://i.pravatar.cc/150?img=25',
displayName: 'Lisa Queen',
level: 44,
coins: 67000,
createdAt: DateTime.now(),
),
];
}

List<UserModel> _getMockLeaders() {
return [
UserModel(
id: '1',
username: 'champion_x',
email: 'champion@test.com',
avatar: 'https://i.pravatar.cc/150?img=33',
displayName: 'Champion X',
level: 58,
coins: 125000,
createdAt: DateTime.now(),
),
UserModel(
id: '2',
username: 'pro_gamer',
email: 'pro@test.com',
avatar: 'https://i.pravatar.cc/150?img=35',
displayName: 'Pro Gamer',
level: 52,
coins: 98500,
createdAt: DateTime.now(),
),
UserModel(
id: '3',
username: 'lucky_star',
email: 'lucky@test.com',
avatar: 'https://i.pravatar.cc/150?img=38',
displayName: 'Lucky Star',
level: 47,
coins: 87200,
createdAt: DateTime.now(),
),
];
}

List<UserModel> _getMockLeadersExtended() {
return [
..._getMockLeaders(),
UserModel(
id: '4',
username: 'master_player',
email: 'master@test.com',
avatar: 'https://i.pravatar.cc/150?img=40',
displayName: 'Master Player',
level: 45,
coins: 76000,
createdAt: DateTime.now(),
),
UserModel(
id: '5',
username: 'game_wizard',
email: 'wizard@test.com',
avatar: 'https://i.pravatar.cc/150?img=42',
displayName: 'Game Wizard',
level: 43,
coins: 68500,
createdAt: DateTime.now(),
),
UserModel(
id: '6',
username: 'coin_hunter',
email: 'coin@test.com',
avatar: 'https://i.pravatar.cc/150?img=44',
displayName: 'Coin Hunter',
level: 41,
coins: 62000,
createdAt: DateTime.now(),
),
UserModel(
id: '7',
username: 'victory_king',
email: 'victory@test.com',
avatar: 'https://i.pravatar.cc/150?img=46',
displayName: 'Victory King',
level: 39,
coins: 55000,
createdAt: DateTime.now(),
),
UserModel(
id: '8',
username: 'elite_player',
email: 'elite@test.com',
avatar: 'https://i.pravatar.cc/150?img=48',
displayName: 'Elite Player',
level: 37,
coins: 48500,
createdAt: DateTime.now(),
),
UserModel(
id: '9',
username: 'super_gamer',
email: 'super@test.com',
avatar: 'https://i.pravatar.cc/150?img=50',
displayName: 'Super Gamer',
level: 35,
coins: 42000,
createdAt: DateTime.now(),
),
UserModel(
id: '10',
username: 'rising_star',
email: 'rising@test.com',
avatar: 'https://i.pravatar.cc/150?img=52',
displayName: 'Rising Star',
level: 33,
coins: 38000,
createdAt: DateTime.now(),
),
];
}
}

