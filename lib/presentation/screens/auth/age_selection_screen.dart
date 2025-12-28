import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../providers/auth_provider.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/gradient_background.dart';

class AgeSelectionScreen extends StatefulWidget {
  const AgeSelectionScreen({super.key});

  @override
  State<AgeSelectionScreen> createState() => _AgeSelectionScreenState();
}

class _AgeSelectionScreenState extends State<AgeSelectionScreen> {
  late FixedExtentScrollController _scrollController;
  int _selectedAge = 27;

  @override
  void initState() {
    super.initState();
    _scrollController = FixedExtentScrollController(initialItem: 9); // 27 - 18 = 9
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground.purple(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.paddingScreen * 2),
            child: Column(
              children: [
                // Skip Button
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => context.go('/main'),
                    child: Text(
                      AppStrings.skip,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: AppDimensions.xl),

                // Title
                Text(
                  AppStrings.selectAge,
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const Spacer(),

                // Age Picker
                SizedBox(
                  height: 300,
                  child: Stack(
                    children: [
                      // Selection indicator
                      Center(
                        child: Container(
                          height: 80,
                          decoration: BoxDecoration(
                            color: AppColors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusLg,
                            ),
                            border: Border.all(
                              color: AppColors.white,
                              width: 2,
                            ),
                          ),
                        ),
                      ),

                      // Scrollable ages
                      ListWheelScrollView.useDelegate(
                        controller: _scrollController,
                        itemExtent: 80,
                        physics: const FixedExtentScrollPhysics(),
                        diameterRatio: 1.5,
                        perspective: 0.003,
                        onSelectedItemChanged: (index) {
                          setState(() {
                            _selectedAge = 18 + index;
                          });
                        },
                        childDelegate: ListWheelChildBuilderDelegate(
                          builder: (context, index) {
                            final age = 18 + index;
                            final isSelected = age == _selectedAge;

                            return Center(
                              child: Text(
                                '$age',
                                style: Theme.of(context)
                                    .textTheme
                                    .displayLarge
                                    ?.copyWith(
                                  color: isSelected
                                      ? AppColors.white
                                      : AppColors.white.withOpacity(0.4),
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w500,
                                  fontSize: isSelected ? 64 : 48,
                                ),
                              ),
                            );
                          },
                          childCount: 83, // 18 to 100
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Next Button
                CustomButton(
                  text: AppStrings.next,
                  onPressed: () async {
                    await context.read<AuthProvider>().updateProfile(
                      age: _selectedAge,
                    );
                    if (context.mounted) {
                      context.go('/main');
                    }
                  },
                  gradient: AppColors.pinkGradient,
                ),

                const SizedBox(height: AppDimensions.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}