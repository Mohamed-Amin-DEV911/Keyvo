import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:keyvo/core/constants/images.dart';
import 'package:keyvo/core/widgets/buttons/app_buttons.dart.dart';
import '../widgets/onboarding_page.dart';
import '../widgets/page_indicator.dart';
import '../../domain/onboarding_page_data.dart';

class OnboardingPageView extends StatefulWidget {
  const OnboardingPageView({super.key});

  @override
  State<OnboardingPageView> createState() => _OnboardingPageViewState();
}

class _OnboardingPageViewState extends State<OnboardingPageView> {
  final controller = PageController();
  int index = 0;

  final pages = [
    OnboardingPageData(image: Kimages.onboarding1, title: 'Welcome to\nKEYVO'),
    OnboardingPageData(
      image: Kimages.onboarding2,
      title: 'Lets Start\nA New Experience\nWith Car rental.',
      description:
          '\n\n\n\n\n\n\n\n\n\n\n\n\n\nDiscover your next adventure with KEYVO. We’re here to provide you with a seamless car rental experience. Let’s get started on your journey.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: controller,
            itemCount: pages.length,
            onPageChanged: (i) => setState(() => index = i),
            itemBuilder: (_, i) {
              final page = pages[i];
              return OnboardingPage(
                image: page.image,
                title: page.title,
                description: page.description,
              );
            },
          ),

          // Bottom area
          Positioned(
            left: 20,
            right: 20,
            bottom: 40,
            child: Column(
              children: [
                PageIndicator(count: pages.length, index: index),
                const SizedBox(height: 20),
                AppButtons.primary(
                  label: index == 0 ? 'Next' : 'Get Started',
                  onPressed: () {
                    index == 0
                        ? controller.nextPage(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeInOut,
                          )
                        : context.push('/signup');
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
