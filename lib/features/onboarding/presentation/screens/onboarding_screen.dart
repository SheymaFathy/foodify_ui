import 'package:flutter/material.dart';
import 'package:foodify_ui/features/onboarding/presentation/widgets/onboarding_page_item.dart';

import '../data/onboarding_data.dart';
import '../widgets/onboarding_footer.dart';
import '../widgets/onboarding_skip_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  bool get isLast => _index == onboardingPages.length - 1;

  void next() {
    if (isLast) return;
    _controller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void onChanged(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const OnboardingSkipButton(),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: onChanged,
                itemCount: onboardingPages.length,
                itemBuilder: (_, i) =>
                    OnboardingPageItem(item: onboardingPages[i]),
              ),
            ),
            OnboardingFooter(
              currentIndex: _index,
              isLast: isLast,
              onNext: next,
            ),
          ],
        ),
      ),
    );
  }
}
