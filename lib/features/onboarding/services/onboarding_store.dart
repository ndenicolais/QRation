// QRation — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:shared_preferences/shared_preferences.dart';

/// Whether the first-launch introduction has been completed or skipped.
class OnboardingStore {
  OnboardingStore(this._prefs);

  static const key = 'seen_onboarding';

  final SharedPreferences _prefs;

  static Future<OnboardingStore> load() async =>
      OnboardingStore(await SharedPreferences.getInstance());

  bool get seen => _prefs.getBool(key) ?? false;

  Future<void> markSeen() => _prefs.setBool(key, true);
}
