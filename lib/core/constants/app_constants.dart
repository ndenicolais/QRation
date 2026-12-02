// QRation — Copyright © 2026 Nicola De Nicolais — All Rights Reserved.
// Licensed under a source-available, non-commercial license. See LICENSE.
//
// Commercial use, including publishing or monetizing on any app store,
// requires explicit written permission from the copyright holder.
//
// Author: Nicola De Nicolais
// Contact: ndn21dev@gmail.com
// GitHub: https://github.com/ndenicolais

import 'package:ming_cute_icons/ming_cute_icons.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qration/features/codes/models/code_social_model.dart';

class AppConstants {
  // Developer
  static const String developerName = 'Nicola De Nicolais';
  static const String developerEmail = 'ndn21dev@gmail.com';

  /// Date shown as "last updated" in the privacy policy (in-app and
  /// PRIVACY.md must stay in sync).
  static final DateTime privacyPolicyUpdatedAt = DateTime(2026, 11, 9);

  // URI
  static final Uri uriMail = Uri(
    scheme: 'mailto',
    path: developerEmail,
    query: 'subject=QRation',
  );
  static final Uri uriGithubProfile =
      Uri.parse('https://github.com/ndenicolais');
  static final Uri uriGithubLink = Uri.parse('https://ndenicolais.github.io/');

  /// Portfolio page of the app: opened by "Project page", sent by "Share".
  static final Uri uriProjectPage =
      Uri.parse('https://ndenicolais.github.io/qration/');
  static final Uri uriGithubRepository =
      Uri.parse('https://github.com/ndenicolais/QRation');
  static final Uri uriPrivacyPolicy =
      Uri.parse('https://ndenicolais.github.io/qration/privacy/');

  // BarcodeTypes - ordered as shown in UI
  static final List<BarcodeType> customOrderedBarcodeTypes = [
    BarcodeType.text,
    BarcodeType.url,
    BarcodeType.email,
    BarcodeType.phone,
    BarcodeType.sms,
    BarcodeType.contactInfo,
    BarcodeType.geo,
    BarcodeType.wifi,
    BarcodeType.calendarEvent,
    BarcodeType.product,
    BarcodeType.isbn,
    BarcodeType.driverLicense,
  ];

  // Social codes
  static final List<CodeSocial> socialCodesList = [
    CodeSocial(
      name: 'YouTube',
      url: 'https://www.youtube.com/channel/',
      icon: MingCuteIcons.mgc_youtube_fill,
    ),
    CodeSocial(
      name: 'Facebook',
      url: 'https://www.facebook.com/',
      icon: MingCuteIcons.mgc_facebook_fill,
    ),
    CodeSocial(
      name: 'Instagram',
      url: 'https://www.instagram.com/',
      icon: MingCuteIcons.mgc_instagram_fill,
    ),
    CodeSocial(
      name: 'TikTok',
      url: 'https://www.tiktok.com/',
      icon: MingCuteIcons.mgc_tiktok_fill,
    ),
    CodeSocial(
      name: 'Telegram',
      url: 'https://telegram.org/',
      icon: MingCuteIcons.mgc_telegram_fill,
    ),
    CodeSocial(
      name: 'LinkedIn',
      url: 'https://www.linkedin.com/',
      icon: MingCuteIcons.mgc_linkedin_fill,
    ),
    CodeSocial(
      name: 'X',
      url: 'https://x.com/',
      icon: MingCuteIcons.mgc_social_x_fill,
    ),
    CodeSocial(
      name: 'Pinterest',
      url: 'https://www.pinterest.com/',
      icon: MingCuteIcons.mgc_pinterest_fill,
    ),
    CodeSocial(
      name: 'Spotify',
      url: 'https://open.spotify.com/',
      icon: MingCuteIcons.mgc_spotify_fill,
    ),
    CodeSocial(
      name: 'WhatsApp',
      url: 'https://wa.me/',
      icon: MingCuteIcons.mgc_whatsapp_fill,
    ),
  ];
}
