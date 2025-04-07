import 'dart:developer';
import 'package:arabian_peaks_app/main.dart';
import 'package:arabian_peaks_app/utils/colors.dart';
import 'package:arabian_peaks_app/utils/images.dart';
import 'package:flutter/material.dart';

import '../../../localization/language_constrants.dart';
import '../../../shared/component/button/custom_button.dart';
import '../../../utils/custom_themes.dart';
import 'get_started_screen.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  void _goToNextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _finishOnboarding() {
    prefs?.setBool('Onboarding', true);
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500), // Adjust animation speed
        pageBuilder: (context, animation, secondaryAnimation) => const GetStartedScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // PageView for onboarding pages
          PageView(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            children:  [
              OnboardingPage(
                title: '${getTranslated('onboarding_1_title', context)}',
                subtitle:'${getTranslated('onboarding_1_subtitle', context)}',
                caption: '${getTranslated('onboarding_1_caption', context)}',
              ),
              OnboardingPage(
                title: '${getTranslated('onboarding_1_title', context)}',
                subtitle:'${getTranslated('onboarding_1_subtitle', context)}',
                caption: '${getTranslated('onboarding_1_caption', context)}',
              ),
              OnboardingPage(
                title: '${getTranslated('onboarding_1_title', context)}',
                subtitle:'${getTranslated('onboarding_1_subtitle', context)}',
                caption: '${getTranslated('onboarding_1_caption', context)}',
              ),


            ],
          ),
          // Bottom Content (Indicators and Buttons)
          Positioned(
            bottom: 30,
            left: 24,
            right: 24,
            child: Column(
              children: [
                // Page Indicators
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    3, // Number of pages
                        (index) => Indicator(isActive: _currentPage == index),
                  ),
                ),
                const SizedBox(height: 24),
                // Buttons

                  CustomButton(
                      onTap: (){
                        _currentPage == 2 ? _finishOnboarding() : _goToNextPage();
                  },
                    title: '${getTranslated('get_stated', context)}',
                    textColor: Colors.white,
                    color: ColorResources.primaryColor,
                  )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Page UI
class OnboardingPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String caption;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image
        Positioned.fill(
          child: Image.asset(
            Images.onboarding,
            fit: BoxFit.cover,
          ),
        ),
        // Gradient Overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
        // Text Content
        Padding(
          padding: const EdgeInsets.only(
            bottom: 120,
            left: 16,
            right: 16,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                caption,
                style: TextStyles().getTitleStyle(fontSize: 16).copyWith(color: Colors.white),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: TextStyles().getRegularStyle(fontSize: 26).copyWith(
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: TextStyles().getTitleStyle(fontSize: 16).copyWith(
                  color: Colors.white
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}

// Indicator Dots
class Indicator extends StatelessWidget {
  final bool isActive;

  const Indicator({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isActive ? 16 : 8,
      height: isActive ? 16 : 8,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: isActive ? ColorResources.primaryColor : Colors.white54,
        shape: BoxShape.circle,
      ),
    );
  }
}
