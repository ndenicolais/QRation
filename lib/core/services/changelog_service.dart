// QRation — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:qration/core/constants/changelog.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Decides which changelog entries to show after an update.
class ChangelogService {
  /// Kept from the earlier dialog (the shared guide uses
  /// `last_seen_changelog_version`): renaming it would make every installed
  /// app look like a fresh install and skip the next update's entries.
  static const String prefsLastSeenVersion = 'changelog_last_seen_version';

  /// Returns the entries newer than the version the user last saw and not
  /// newer than [currentVersion], and records [currentVersion] as seen.
  ///
  /// With nothing recorded yet only the entry of [currentVersion] is shown:
  /// a fresh install and the first update that ships the dialog look the
  /// same, and showing nothing would hide the first changelog from every
  /// existing user.
  static Future<List<ChangelogEntry>> pendingEntries(
    String currentVersion, {
    List<ChangelogEntry>? entries,
  }) async {
    final all = entries ?? changelogEntries;
    final prefs = await SharedPreferences.getInstance();
    final lastSeen = prefs.getString(prefsLastSeenVersion);

    if (lastSeen != null && compareVersions(lastSeen, currentVersion) >= 0) {
      return const []; // same version, or a downgrade
    }
    await prefs.setString(prefsLastSeenVersion, currentVersion);

    bool isPending(ChangelogEntry e) =>
        compareVersions(e.version, currentVersion) <= 0 &&
        (lastSeen == null
            ? compareVersions(e.version, currentVersion) == 0
            : compareVersions(e.version, lastSeen) > 0);
    return all.where(isPending).toList();
  }

  /// Compares `major.minor.patch` numerically: negative if [a] < [b].
  /// Missing or non-numeric parts count as 0; a `+build` suffix is ignored.
  static int compareVersions(String a, String b) {
    List<int> parts(String v) =>
        v.split('+').first.split('.').map((p) => int.tryParse(p) ?? 0).toList();
    final pa = parts(a), pb = parts(b);
    for (var i = 0; i < 3; i++) {
      final x = i < pa.length ? pa[i] : 0;
      final y = i < pb.length ? pb[i] : 0;
      if (x != y) return x.compareTo(y);
    }
    return 0;
  }
}
