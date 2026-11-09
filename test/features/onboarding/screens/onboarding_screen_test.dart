// QRation — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:qration/features/onboarding/screens/onboarding_screen.dart';
import 'package:qration/l10n/app_localizations.dart';

Future<void> _pump(
  WidgetTester tester, {
  Future<void> Function()? onFinish,
  bool disableAnimations = false,
}) async {
  tester.view.physicalSize = const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    GetMaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => Get.to(
                () => MediaQuery(
                  data: MediaQuery.of(context)
                      .copyWith(disableAnimations: disableAnimations),
                  child: OnboardingScreen(onFinish: onFinish),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

int _page(WidgetTester tester) =>
    tester.widget<PageView>(find.byType(PageView)).controller!.page!.round();

void main() {
  setUp(() => Get.testMode = true);

  testWidgets('first launch: skip calls onFinish', (tester) async {
    var finished = 0;
    await _pump(tester, onFinish: () async => finished++);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(finished, 1);
    expect(find.byType(OnboardingScreen), findsOneWidget);
  });

  testWidgets('replay: skip closes the screen', (tester) async {
    await _pump(tester);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.text('open'), findsOneWidget);
  });

  testWidgets('next button moves to the following page', (tester) async {
    await _pump(tester);

    await tester.tap(find.byTooltip('Next'));
    await tester.pumpAndSettle();

    expect(_page(tester), 1);
  });

  testWidgets('every page has readable text and the last one finishes',
      (tester) async {
    var finished = 0;
    await _pump(tester, onFinish: () async => finished++);

    const pages = 5;
    for (var i = 0; i < pages; i++) {
      expect(_page(tester), i);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      if (i < pages - 1) {
        await tester.tap(find.byTooltip('Next'));
        await tester.pumpAndSettle();
      }
    }

    expect(find.byTooltip('Next'), findsNothing);
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(finished, 1);
  });

  testWidgets('with animations removed the page changes in one frame',
      (tester) async {
    await _pump(tester, disableAnimations: true);

    await tester.tap(find.byTooltip('Next'));
    await tester.pump();

    expect(_page(tester), 1);
    // Let the page's entrance animations finish before the tree is disposed.
    await tester.pumpAndSettle();
  });
}
