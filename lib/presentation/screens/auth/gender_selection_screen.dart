import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../providers/auth_provider.dart';

class GenderSelectionScreen extends StatefulWidget {
  const GenderSelectionScreen({super.key});

  @override
  State<GenderSelectionScreen> createState() => _GenderSelectionScreenState();
}

class _GenderSelectionScreenState extends State<GenderSelectionScreen>
    with TickerProviderStateMixin {
  String? _selectedGender;
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _glowController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 0.3, end: 0.7).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF6B2D9E),
              Color(0xFF4A1B7F),
              Color(0xFF2E1554),
              Color(0xFF1A0A2E),
            ],
            stops: [0.0, 0.3, 0.6, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Background effects
            _buildBackgroundEffects(size),

            // Main content
            SafeArea(
              child: Column(
                children: [
                  // Header
                  _buildHeader(),

                  const Spacer(),

                  // Title
                  _buildTitle(),

                  const SizedBox(height: 50),

                  // Gender options
                  _buildGenderOptions(),

                  const Spacer(),

                  // Continue button
                  _buildContinueButton(),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundEffects(Size size) {
    return Stack(
      children: [
        // Pink glow
        Positioned(
          top: size.height * 0.2,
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

        // Purple glow
        Positioned(
          bottom: size.height * 0.2,
          left: -100,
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
                      const Color(0xFF9C27B0).withOpacity(_glowAnimation.value * 0.25),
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

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                ),
              ),
              child: const Icon(
                FeatherIcons.arrowLeft,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),

          // Progress indicator
          Row(
            children: List.generate(3, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: index == 0 ? 30 : 10,
                height: 10,
                decoration: BoxDecoration(
                  gradient: index == 0
                      ? const LinearGradient(
                    colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
                  )
                      : null,
                  color: index != 0 ? Colors.white.withOpacity(0.3) : null,
                  borderRadius: BorderRadius.circular(5),
                ),
              );
            }),
          ),

          // Skip button
          GestureDetector(
            onTap: () => context.go('/main'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                ),
              ),
              child: const Text(
                'Skip',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      children: [
        const Text(
          '👤',
          style: TextStyle(fontSize: 50),
        ),
        const SizedBox(height: 20),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Colors.white, Color(0xFFFF6B9D)],
          ).createShader(bounds),
          child: const Text(
            'What\'s your gender?',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'This helps us personalize your experience',
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderOptions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: _buildGenderCard(
              emoji: '👨',
              label: 'He/Him',
              value: 'male',
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: _buildGenderCard(
              emoji: '👩',
              label: 'She/Her',
              value: 'female',
              gradient: const LinearGradient(
                colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenderCard({
    required String emoji,
    required String label,
    required String value,
    required Gradient gradient,
  }) {
    final isSelected = _selectedGender == value;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedGender = value);
        _scaleController.forward().then((_) => _scaleController.reverse());
      },
      child: AnimatedBuilder(
        animation: _glowAnimation,
        builder: (context, child) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: isSelected ? gradient : null,
              color: isSelected ? null : Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isSelected
                    ? Colors.white.withOpacity(0.5)
                    : Colors.white.withOpacity(0.2),
                width: isSelected ? 2 : 1,
              ),
              boxShadow: isSelected
                  ? [
                BoxShadow(
                  color: (gradient as LinearGradient)
                      .colors
                      .first
                      .withOpacity(_glowAnimation.value * 0.5),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ]
                  : null,
            ),
            child: Column(
              children: [
                // Emoji with background
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? Colors.white.withOpacity(0.2)
                        : Colors.white.withOpacity(0.1),
                  ),
                  child: Center(
                    child: Text(
                      emoji,
                      style: const TextStyle(fontSize: 60),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Label
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),

                // Selected indicator
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? Colors.white
                        : Colors.white.withOpacity(0.2),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.5),
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? const Icon(
                    Icons.check,
                    color: Color(0xFFFF1B8D),
                    size: 16,
                  )
                      : null,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildContinueButton() {
    final hasSelection = _selectedGender != null;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GestureDetector(
        onTap: hasSelection
            ? () {
          context.read<AuthProvider>().updateProfile(
            gender: _selectedGender,
          );
          context.push('/age-selection');
        }
            : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            gradient: hasSelection
                ? const LinearGradient(
              colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
            )
                : null,
            color: hasSelection ? null : Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
            boxShadow: hasSelection
                ? [
              BoxShadow(
                color: const Color(0xFFFF1B8D).withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Continue',
                style: TextStyle(
                  color: hasSelection
                      ? Colors.white
                      : Colors.white.withOpacity(0.5),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_rounded,
                color: hasSelection
                    ? Colors.white
                    : Colors.white.withOpacity(0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}