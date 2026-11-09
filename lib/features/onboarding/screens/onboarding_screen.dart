// QRation — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:qration/core/theme/app_radius.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:qration/l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:ming_cute_icons/ming_cute_icons.dart';
import 'package:qration/core/theme/app_colors.dart';
import 'package:qration/core/utils/custom_icons.dart';
import 'package:qration/core/widgets/app_logo.dart';
import 'package:qration/features/onboarding/models/onboarding_info.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

/// Swipeable introduction. On first launch [onFinish] records it as seen and
/// opens the next screen; without it (replay from Info) finishing or skipping
/// just closes the route and the flag is left untouched.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, this.onFinish});

  final Future<void> Function()? onFinish;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _currentPage = 0;

  // Backgrounds alternate white, blue and gold. Text on gold is dark blue:
  // white on gold is about 2.2:1, below the 4.5:1 needed for body text.
  List<OnboardingInfo> _buildItems(AppLocalizations l10n) => [
        OnboardingInfo(
          backgroundColor: AppColors.surfaceLight,
          title: l10n.onboarding_welcome_title,
          titleColor: AppColors.qrBlue,
          iconColor: AppColors.qrGold,
          description: l10n.onboarding_welcome_description,
          descriptionColor: AppColors.qrBlue,
        ),
        OnboardingInfo(
          backgroundColor: AppColors.qrBlue,
          title: l10n.onboarding_scan_title,
          titleColor: AppColors.qrGold,
          icon: CustomIcons.onboardingScan,
          iconColor: AppColors.qrWhite,
          description: l10n.onboarding_scan_description,
          descriptionColor: AppColors.qrGold,
        ),
        OnboardingInfo(
          backgroundColor: AppColors.qrGold,
          title: l10n.onboarding_create_title,
          titleColor: AppColors.qrBlueDark,
          icon: CustomIcons.onboardingCreate,
          iconColor: AppColors.qrBlueDark,
          description: l10n.onboarding_create_description,
          descriptionColor: AppColors.qrBlueDark,
        ),
        OnboardingInfo(
          backgroundColor: AppColors.surfaceLight,
          title: l10n.onboarding_organize_title,
          titleColor: AppColors.qrBlue,
          icon: CustomIcons.onboardingSave,
          iconColor: AppColors.qrGold,
          description: l10n.onboarding_organize_description,
          descriptionColor: AppColors.qrBlue,
        ),
        OnboardingInfo(
          backgroundColor: AppColors.qrBlue,
          title: l10n.onboarding_export_title,
          titleColor: AppColors.qrGold,
          icon: MingCuteIcons.mgc_file_export_fill,
          iconColor: AppColors.qrWhite,
          description: l10n.onboarding_export_description,
          descriptionColor: AppColors.qrGold,
        ),
      ];

  Future<void> _finish() async {
    final onFinish = widget.onFinish;
    if (onFinish != null) {
      await onFinish();
    } else {
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final items = _buildItems(l10n);
    final isLast = _currentPage == items.length - 1;
    final bg = items[_currentPage].backgroundColor;

    return PopScope(
      // First launch has nowhere to go back to; a replay can be closed.
      canPop: widget.onFinish == null,
      child: Scaffold(
        backgroundColor: bg,
        body: SafeArea(
          child: Stack(
            children: [
              PageView.builder(
                controller: _controller,
                itemCount: items.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (_, i) => _OnboardingPage(item: items[i]),
              ),
              Positioned(
                bottom: 40,
                left: 24,
                right: 24,
                child: isLast
                    ? _FinishButton(onTap: _finish, item: items.last)
                    : _NavRow(
                        controller: _controller,
                        items: items,
                        currentPage: _currentPage,
                        bg: bg,
                        onSkip: _finish,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  final OnboardingInfo item;
  const _OnboardingPage({required this.item});

  @override
  Widget build(BuildContext context) {
    // Scrollable so long texts or a 200% font scale never overflow; the
    // bottom padding keeps the text clear of the buttons drawn over the page.
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(32, 24, 32, 112),
        child: ConstrainedBox(
          constraints: BoxConstraints(
              minHeight: math.max(0, constraints.maxHeight - 136)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  color: item.iconColor.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: item.icon == null
                    ? AppLogo(size: 96, color: item.iconColor)
                    : Icon(item.icon, size: 72, color: item.iconColor),
              ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
              const SizedBox(height: 40),
              Text(
                item.title,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: item.titleColor,
                    ),
                textAlign: TextAlign.center,
              )
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 400.ms)
                  .slideY(begin: 0.2, end: 0),
              const SizedBox(height: 20),
              Text(
                item.description,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: item.descriptionColor,
                      height: 1.6,
                    ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 300.ms, duration: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavRow extends StatelessWidget {
  final PageController controller;
  final List<OnboardingInfo> items;
  final int currentPage;
  final Color bg;
  final VoidCallback onSkip;

  const _NavRow({
    required this.controller,
    required this.items,
    required this.currentPage,
    required this.bg,
    required this.onSkip,
  });

  Color get _indicatorColor => items[currentPage].iconColor;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton(
          onPressed: onSkip,
          child: Text(l10n.onboarding_skip,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: items[currentPage].descriptionColor,
                  )),
        ),
        // The dots are 8 dp tall, too small to tap: screen readers get the
        // page position as text and swipe or use the buttons to move.
        Semantics(
          label: l10n.onboarding_page_indicator(currentPage + 1, items.length),
          child: ExcludeSemantics(
            child: AnimatedSmoothIndicator(
              activeIndex: currentPage,
              count: items.length,
              effect: ExpandingDotsEffect(
                dotWidth: 8,
                dotHeight: 8,
                activeDotColor: _indicatorColor,
                dotColor: _indicatorColor.withValues(alpha: 0.3),
              ),
            ),
          ),
        ),
        Tooltip(
          message: l10n.onboarding_next,
          child: Semantics(
            button: true,
            child: GestureDetector(
              onTap: () {
                // "Remove animations" on: change page without sliding.
                if (MediaQuery.disableAnimationsOf(context)) {
                  controller.jumpToPage(currentPage + 1);
                } else {
                  controller.nextPage(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                }
              },
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _indicatorColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  MingCuteIcons.mgc_arrow_right_fill,
                  color: items[currentPage].backgroundColor,
                  size: 22,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FinishButton extends StatelessWidget {
  final VoidCallback onTap;
  final OnboardingInfo item;
  const _FinishButton({required this.onTap, required this.item});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Semantics(
        button: true,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            decoration: BoxDecoration(
              color: item.iconColor,
              borderRadius: BorderRadius.circular(AppRadius.large),
            ),
            child: Text(
              AppLocalizations.of(context)!.onboarding_get_started,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: item.backgroundColor,
                  ),
            ),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 400.ms)
        .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1));
  }
}
