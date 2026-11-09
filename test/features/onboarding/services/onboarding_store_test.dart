// QRation — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:flutter_test/flutter_test.dart';
import 'package:qration/features/onboarding/services/onboarding_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('is not seen on a fresh install', () async {
    SharedPreferences.setMockInitialValues({});
    expect((await OnboardingStore.load()).seen, isFalse);
  });

  test('markSeen persists the flag', () async {
    SharedPreferences.setMockInitialValues({});
    await (await OnboardingStore.load()).markSeen();

    expect((await OnboardingStore.load()).seen, isTrue);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(OnboardingStore.key), isTrue);
  });

  test('reads the flag saved by older versions', () async {
    SharedPreferences.setMockInitialValues({'seen_onboarding': true});
    expect((await OnboardingStore.load()).seen, isTrue);
  });
}
