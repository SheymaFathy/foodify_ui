import 'package:flutter/material.dart';
import 'package:foodify_ui/app/theme/app_spacing.dart';
import 'onboarding_indicator.dart';

class OnboardingFooter extends StatelessWidget {
  final int currentIndex;
  final bool isLast;
  final VoidCallback onNext;

  const OnboardingFooter({
    super.key,
    required this.currentIndex,
    required this.isLast,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          OnboardingIndicator(currentIndex: currentIndex),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: onNext,
              child: Text(
                isLast ? 'Get Started' : 'Next',
              ),
            ),
          ),
        ],
      ),
    );
  }
}