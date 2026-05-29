import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:labbaik/core/router/route_path.dart';
import 'package:labbaik/core/theme/theme.dart';

import '../widgets/language_selector_widget.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final PageController _pageController;
  Timer? _autoScrollTimer;
  int _currentPage = 0;

  List<_OnboardingSlide> get _slides => [
    _OnboardingSlide(
      title: 'auth.onboarding.slide1_title'.tr(),
      body: 'auth.onboarding.slide1_body'.tr(),
    ),
    _OnboardingSlide(
      title: 'auth.onboarding.slide2_title'.tr(),
      body: 'auth.onboarding.slide2_body'.tr(),
    ),
    _OnboardingSlide(
      title: 'auth.onboarding.slide3_title'.tr(),
      body: 'auth.onboarding.slide3_body'.tr(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);

    _pageController = PageController();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentPage < _slides.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset('assets/images/onboarding_bg.png'),
          ),
          SafeArea(
            child: Padding(
              padding: .symmetric(horizontal: AppSpacing.screenH),
              child: SizedBox(
                child: Column(
                  spacing: AppSpacing.contentSpacing,
                  mainAxisSize: .max,
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: .end,
                      children: [LanguageSelector()],
                    ),

                    _Logo(),

                    _BottomContent(
                      pageController: _pageController,
                      slides: _slides,
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      currentPage: _currentPage,
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: SizedBox(
                        width: double.maxFinite,
                        height: AppSpacing.buttonHeight,
                        child: ElevatedButton(
                          onPressed: () async {
                            final status =
                                await Permission.locationWhenInUse.status;
                            if (!context.mounted) return;
                            if (status.isGranted) {
                              context.go(RoutePath.loginHome);
                            } else {
                              context.go(RoutePath.locationPermission);
                            }
                          },
                          child: Text(
                            'Get Started',
                            style: AppTextStyles.buttonPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 200.w,
        child: SvgPicture.asset(
          'assets/icons/Logo.svg',
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => _LogoFallback(),
        ),
      ),
    );
  }
}

class _LogoFallback extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.store_rounded, size: 72.r, color: AppColors.primary),
        SizedBox(height: 12.h),
        Text(
          'Labbaik',
          style: AppTextStyles.heading1.copyWith(color: AppColors.primary),
        ),
      ],
    );
  }
}

class _BottomContent extends StatelessWidget {
  final PageController pageController;
  final List<_OnboardingSlide> slides;
  final ValueChanged<int> onPageChanged;
  final int currentPage;

  const _BottomContent({
    required this.pageController,
    required this.slides,
    required this.onPageChanged,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        spacing: AppSpacing.contentSpacing,
        children: [
          SizedBox(
            height: 140.h,
            child: PageView.builder(
              controller: pageController,
              onPageChanged: onPageChanged,
              itemCount: slides.length,
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: .start,
                  spacing: 10.h,
                  children: [
                    Text(
                      slides[index].title,
                      style: AppTextStyles.heading1.copyWith(height: 0),
                    ),

                    Text(slides[index].body, style: AppTextStyles.bodyLarge),
                  ],
                );
              },
            ),
          ),

          _PageDots(totalDots: slides.length, activeDot: currentPage),
        ],
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  final int totalDots;
  final int activeDot;

  const _PageDots({required this.totalDots, required this.activeDot});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(totalDots, (index) {
        final isActive = index == activeDot;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: EdgeInsets.only(right: index < totalDots - 1 ? 6.w : 0),
          width: 6.w,
          height: 6.h,
          decoration: BoxDecoration(
            color: isActive ? AppColors.dotActive : AppColors.dotInactive,
            borderRadius: BorderRadius.circular(3.r),
          ),
        );
      }),
    );
  }
}

class _OnboardingSlide {
  final String title;
  final String body;

  const _OnboardingSlide({required this.title, required this.body});
}
