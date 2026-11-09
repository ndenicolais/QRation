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
import 'package:ming_cute_icons/ming_cute_icons.dart';
import 'package:qration/core/theme/app_radius.dart';
import 'package:qration/core/widgets/app_textfield.dart';
import 'package:qration/l10n/app_localizations.dart';

/// Asks an email/password user for the password before account deletion.
/// Pops with the password, or with `null` when cancelled.
class ReauthPasswordDialog extends StatefulWidget {
  const ReauthPasswordDialog({super.key});

  static Future<String?> show(BuildContext context) => showDialog<String>(
        context: context,
        builder: (_) => const ReauthPasswordDialog(),
      );

  @override
  State<ReauthPasswordDialog> createState() => _ReauthPasswordDialogState();
}

class _ReauthPasswordDialogState extends State<ReauthPasswordDialog> {
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _visible = false;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(context, _passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.extraLarge)),
      backgroundColor: theme.colorScheme.surface,
      title: Text(l10n.delete_reauth_title, style: theme.textTheme.titleLarge),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Text(
                l10n.delete_reauth_message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              AppTextField(
                controller: _passwordController,
                label: l10n.login_password,
                obscureText: !_visible,
                autofocus: true,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                prefixIcon: const Icon(MingCuteIcons.mgc_lock_line),
                suffixIcon: IconButton(
                  tooltip: _visible ? l10n.password_hide : l10n.password_show,
                  icon: Icon(_visible
                      ? MingCuteIcons.mgc_eye_line
                      : MingCuteIcons.mgc_eye_close_line),
                  onPressed: () => setState(() => _visible = !_visible),
                ),
                validator: (v) =>
                    (v == null || v.isEmpty) ? l10n.validator_password : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            l10n.custom_delete_dialog_cancel,
            style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
          ),
        ),
        ElevatedButton(
          onPressed: _submit,
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.colorScheme.error,
            foregroundColor: theme.colorScheme.onError,
            minimumSize: const Size(80, 40),
          ),
          child: Text(l10n.delete_d_title),
        ),
      ],
    );
  }
}
