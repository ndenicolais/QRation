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
import 'package:get/get.dart';
import 'package:qration/core/routes/app_routes.dart';
import 'package:qration/l10n/app_localizations.dart';

/// Minimum age and privacy policy notice shown before any sign-in or sign-up
/// (GDPR art. 13: the policy must be readable when data is collected).
class AuthPrivacyNotice extends StatelessWidget {
  const AuthPrivacyNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          l10n.auth_privacy_notice,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        TextButton(
          onPressed: () => Get.toNamed(AppRoutes.privacyPolicy),
          child: Text(l10n.policy_screen_title),
        ),
      ],
    );
  }
}
