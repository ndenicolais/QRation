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
import 'package:qration/core/constants/app_constants.dart';
import 'package:qration/core/constants/app_version.dart';
import 'package:qration/features/settings/screens/info_screen.dart';
import 'package:qration/l10n/app_localizations.dart';

Future<void> _pump(WidgetTester tester, {Size size = const Size(400, 1600)}) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  return tester.pumpWidget(
    const GetMaterialApp(
      locale: Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: InfoScreen(),
    ),
  );
}

void main() {
  setUp(() => Get.testMode = true);

  testWidgets('shows identity, version, features, links and credits',
      (tester) async {
    await _pump(tester);
    await tester.pumpAndSettle();

    expect(find.text('QRation'), findsOneWidget);
    expect(find.text('Version ${AppVersion.current}'), findsOneWidget);
    expect(find.text('Project page'), findsOneWidget);
    expect(find.text('Share QRation'), findsOneWidget);
    expect(find.text('Source code'), findsOneWidget);
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Introduction'), findsOneWidget);
    expect(find.text('Open source licenses'), findsOneWidget);
    expect(
      find.text('Designed and developed by ${AppConstants.developerName}'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('lays out without overflow on a narrow phone', (tester) async {
    await _pump(tester, size: const Size(320, 2000));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('limits the content width on tablets', (tester) async {
    await _pump(tester, size: const Size(1200, 1600));
    await tester.pumpAndSettle();

    final card = tester.getSize(find.byType(Card).first);
    expect(card.width, lessThanOrEqualTo(600));
  });

  testWidgets('opens the open source licenses page', (tester) async {
    await _pump(tester);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Open source licenses'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open source licenses'));
    await tester.pumpAndSettle();

    expect(find.byType(LicensePage), findsOneWidget);
  });
}
