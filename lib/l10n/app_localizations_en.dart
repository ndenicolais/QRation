// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onboarding_welcome_title => 'Welcome to QRation';

  @override
  String get onboarding_welcome_description =>
      'Scan, create and keep your QR codes and barcodes, all in one app.';

  @override
  String get onboarding_scan_title => 'Scan';

  @override
  String get onboarding_scan_description =>
      'Point the camera at a code or pick it from an image. With one tap you open the link, join the Wi-Fi network, save the contact or add the event to your calendar.';

  @override
  String get onboarding_create_title => 'Create';

  @override
  String get onboarding_create_description =>
      'Generate codes for 12 content types and 10 social networks. Choose colors and shapes and add a logo in the center.';

  @override
  String get onboarding_organize_title => 'Organize';

  @override
  String get onboarding_organize_description =>
      'Find everything in History and Favorites, with your notes. Your codes are tied to your account and stay available offline too.';

  @override
  String get onboarding_export_title => 'Export and back up';

  @override
  String get onboarding_export_description =>
      'Export your collection to PDF, Excel or CSV and save a backup to restore whenever you want.';

  @override
  String get onboarding_skip => 'Skip';

  @override
  String get onboarding_next => 'Next';

  @override
  String get password_show => 'Show password';

  @override
  String get password_hide => 'Hide password';

  @override
  String onboarding_page_indicator(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get onboarding_get_started => 'Get started';

  @override
  String get welcome_subtitle => 'Your QR code companion';

  @override
  String get welcome_tagline => 'Create. Scan. Save.';

  @override
  String get welcome_login => 'Login';

  @override
  String get welcome_signup => 'Sign Up';

  @override
  String get login_title => 'Welcome back';

  @override
  String get login_subtitle => 'Sign in to continue';

  @override
  String get login_email => 'Email';

  @override
  String get login_password => 'Password';

  @override
  String get login_remember_me => 'Remember me';

  @override
  String get login_forgot_password => 'Forgot password?';

  @override
  String get login_button => 'Log In';

  @override
  String get login_or => 'or continue with';

  @override
  String get login_google => 'Continue with Google';

  @override
  String get auth_privacy_notice =>
      'By continuing you confirm you are at least 14 and have read the privacy policy.';

  @override
  String get login_no_account => 'Don\'t have an account?';

  @override
  String get login_signup => 'Sign up';

  @override
  String get signup_title => 'Create account';

  @override
  String get signup_subtitle => 'Join QRation today';

  @override
  String get signup_name => 'Full name';

  @override
  String get signup_email => 'Email';

  @override
  String get signup_password => 'Password';

  @override
  String get signup_confirm_password => 'Confirm password';

  @override
  String get signup_button => 'Create Account';

  @override
  String get signup_have_account => 'Already have an account?';

  @override
  String get signup_login => 'Log in';

  @override
  String get reset_password_title => 'Reset password';

  @override
  String get reset_password_subtitle =>
      'Enter your email to receive the reset link';

  @override
  String get reset_password_email => 'Email';

  @override
  String get reset_password_button => 'Send reset link';

  @override
  String get validator_email => 'Email';

  @override
  String get validator_password => 'Password';

  @override
  String get validator_name => 'Name';

  @override
  String get validator_confirm_password => 'Passwords do not match';

  @override
  String get toast_delete_success => 'Account deleted successfully';

  @override
  String get toast_delete_error =>
      'Couldn\'t delete the account. Sign in again and retry.';

  @override
  String get validator_name_empty => 'Name cannot be empty';

  @override
  String get validator_email_missing_special => 'Missing @ symbol';

  @override
  String get validator_email_missing_dot => 'Missing . symbol';

  @override
  String get validator_email_required => 'Email is required';

  @override
  String get validator_email_error => 'Invalid email: ';

  @override
  String get validator_password_missing_upper => 'Missing uppercase letter';

  @override
  String get validator_password_missing_lower => 'Missing lowercase letter';

  @override
  String get validator_password_missing_digit => 'Missing digit';

  @override
  String get validator_password_missing_special => 'Missing special character';

  @override
  String get validator_password_missing_lenght =>
      'Password should be at least 8 characters long';

  @override
  String get permission_camera_denied => 'Camera permission denied';

  @override
  String get permission_camera_toast => 'Grant camera permission from settings';

  @override
  String get permission_contacts_denied => 'Contacts permission denied';

  @override
  String get permission_contacts_toast =>
      'Grant contacts permission from settings';

  @override
  String get bottom_nav_item_scan => 'Scan';

  @override
  String get bottom_nav_item_create => 'Create';

  @override
  String get bottom_nav_item_favorites => 'Favorites';

  @override
  String get bottom_nav_item_history => 'History';

  @override
  String get bottom_nav_item_settings => 'Settings';

  @override
  String get tab_created => 'Created';

  @override
  String get tab_scanned => 'Scanned';

  @override
  String get code_create_types_screen_title => 'Select QR Type';

  @override
  String get code_create_types_screen_standard => 'Standard';

  @override
  String get code_create_types_screen_social => 'Social';

  @override
  String get code_create_standard_screen_text_label => 'Text';

  @override
  String get code_create_standard_screen_url_label => 'URL';

  @override
  String get code_create_standard_screen_email_address_label => 'Email';

  @override
  String get code_create_standard_screen_email_subject_label => 'Subject';

  @override
  String get code_create_standard_screen_email_body_label => 'Body';

  @override
  String get code_create_standard_screen_phone_label => 'Phone';

  @override
  String get code_create_standard_screen_sms_phone_label => 'Phone';

  @override
  String get code_create_standard_screen_sms_message_label => 'Message';

  @override
  String get code_create_standard_screen_contact_name_label => 'Name';

  @override
  String get code_create_standard_screen_contact_surname_label => 'Surname';

  @override
  String get code_create_standard_screen_contact_phone_label => 'Phone';

  @override
  String get code_create_standard_screen_contact_email_label => 'Email';

  @override
  String get code_create_standard_screen_geo_latitude_label => 'Latitude';

  @override
  String get code_create_standard_screen_geo_longitude_label => 'Longitude';

  @override
  String get code_create_standard_screen_geo_select_button => 'Select Location';

  @override
  String get code_create_standard_screen_wifi_ssid_label => 'SSID';

  @override
  String get code_create_standard_screen_wifi_password_label => 'Password';

  @override
  String get code_create_standard_screen_wifi_type_label => 'Type';

  @override
  String get code_create_standard_screen_wifi_hidden_label => 'Hidden';

  @override
  String get code_create_standard_screen_calendar_title_label => 'Title';

  @override
  String get code_create_standard_screen_calendar_start_date_label =>
      'Start Date';

  @override
  String get code_create_standard_screen_calendar_end_date_label => 'End Date';

  @override
  String get code_create_standard_screen_calendar_location_label => 'Location';

  @override
  String get code_create_standard_screen_product_label => 'Product';

  @override
  String get code_create_standard_screen_isbn_label => 'ISBN';

  @override
  String get code_create_standard_screen_error_url_length =>
      'The content must be at least 7 characters long.';

  @override
  String get code_create_standard_screen_validator_field_a => 'The field';

  @override
  String get code_create_standard_screen_validator_field_b => 'can\'t be empty';

  @override
  String get code_create_standard_screen_validator_url => 'URL field is empty';

  @override
  String get code_create_standard_screen_validator_number =>
      'Please enter a valid number';

  @override
  String get code_create_standard_screen_eye_title => 'Eye';

  @override
  String get code_create_standard_screen_eye_color => 'Color';

  @override
  String get code_create_standard_screen_eye_rounded => 'Rounded';

  @override
  String get code_create_standard_screen_module_title => 'Module';

  @override
  String get code_create_standard_screen_module_color => 'Color';

  @override
  String get code_create_standard_screen_module_rounded => 'Rounded';

  @override
  String get code_create_standard_screen_logo_title => 'Logo';

  @override
  String get qr_style_pick_logo => 'Choose a logo';

  @override
  String get code_create_standard_screen_dialog_color_text => 'Choose a color';

  @override
  String get code_create_standard_screen_dialog_color_select => 'Select';

  @override
  String get code_create_standard_screen_create_button => 'Create';

  @override
  String get code_create_preview_title => 'Preview';

  @override
  String get qr_preview_semantics => 'QR code preview';

  @override
  String get code_create_style_title => 'Style';

  @override
  String get code_create_standard_screen_toast_success =>
      'QR code successfully added!';

  @override
  String get code_create_standard_screen_toast_error => 'Error saving QR code:';

  @override
  String get code_create_social_screen_url_label => 'Insert URL';

  @override
  String get code_create_social_screen_url_validator => 'Please enter a URL';

  @override
  String get code_create_social_screen_url_details_validator =>
      'Please enter more details to complete the URL';

  @override
  String get code_create_social_screen_whatsapp_label =>
      'Insert WhatsApp Number';

  @override
  String get code_create_social_screen_whatsapp_validator =>
      'Please enter a valid number';

  @override
  String get code_create_social_screen_spotify_artist_label =>
      'Insert Artist Name';

  @override
  String get code_create_social_screen_spotify_artist_validator =>
      'Please enter an artist name';

  @override
  String get code_create_social_screen_spotify_song_label => 'Insert Song Name';

  @override
  String get code_create_social_screen_spotify_song_validator =>
      'Please enter a song name';

  @override
  String get code_create_social_screen_error_url => 'This field is required';

  @override
  String get code_create_social_screen_error_url_www =>
      'The content must start with \'www\' or \'http\'.';

  @override
  String get code_create_social_screen_error_url_length =>
      'The content must be at least 7 characters long.';

  @override
  String get code_create_social_screen_validator_url =>
      'Please enter a valid URL';

  @override
  String get code_create_social_screen_create_button => 'Create';

  @override
  String get code_create_social_screen_toast_success =>
      'QR code successfully added!';

  @override
  String get code_create_social_screen_toast_error => 'Error saving QR code:';

  @override
  String get code_scanner_screen_title => 'QR Scanner';

  @override
  String get code_scanner_screen_camera_hint => 'Scan the QR code';

  @override
  String get code_scanner_screen_tooltip_gallery => 'Scan from an image';

  @override
  String get code_scanner_screen_tooltip_torch_on => 'Turn on the flashlight';

  @override
  String get code_scanner_screen_tooltip_torch_off => 'Turn off the flashlight';

  @override
  String get code_scanner_screen_tooltip_switch_camera => 'Switch camera';

  @override
  String get code_scanner_screen_scan_qr_empty_toast_error =>
      'No QR code found in the image';

  @override
  String get code_scanner_screen_scan_qr_read_toast_error =>
      'Failed to read QR code:';

  @override
  String get code_details_screen_title => 'QR Code Details';

  @override
  String get code_details_screen_date_title => 'Date';

  @override
  String get code_details_screen_type_title => 'Type';

  @override
  String get code_details_screen_title_title => 'QR Code';

  @override
  String get code_details_screen_content_title => 'Content';

  @override
  String get code_details_screen_action_text => 'Copy';

  @override
  String get code_details_screen_action_url => 'Open';

  @override
  String get code_details_screen_action_email => 'Send';

  @override
  String get code_details_screen_action_phone => 'Call';

  @override
  String get code_details_screen_action_sms => 'Message';

  @override
  String get code_details_screen_action_contact => 'Add';

  @override
  String get code_details_screen_action_geo => 'Navigate';

  @override
  String get code_details_screen_action_wifi => 'Connect';

  @override
  String get code_details_screen_action_calendar => 'Add';

  @override
  String get code_details_screen_product => 'Product Code';

  @override
  String get code_details_screen_action_product => 'Search';

  @override
  String get code_details_screen_isbn => 'ISBN Code';

  @override
  String get code_details_screen_action_isbn => 'Search';

  @override
  String get code_details_screen_action_button_copy => 'Copy';

  @override
  String get code_details_screen_action_button_favorite => 'Favorite';

  @override
  String get code_details_screen_action_button_save => 'Save';

  @override
  String get code_details_screen_action_button_share => 'Share';

  @override
  String get code_details_screen_result_copy => 'Content copied to clipboard!';

  @override
  String get code_details_screen_result_contact => 'Contact added!';

  @override
  String get code_details_screen_result_wifi => 'Wi-Fi saved and connected!';

  @override
  String get code_details_screen_result_wifi_error =>
      'Couldn\'t connect to the Wi-Fi network';

  @override
  String get code_details_screen_result_product_amazon => 'Search on Amazon';

  @override
  String get code_details_screen_result_product_ebay => 'Search on Ebay';

  @override
  String get code_details_screen_result_product_google => 'Search on Google';

  @override
  String get code_details_screen_result_isbn_google_books =>
      'Search on Google Books';

  @override
  String get code_details_screen_result_isbn_amazon => 'Search on Amazon';

  @override
  String get code_details_screen_result_isbn_goodreads => 'Search on Goodreads';

  @override
  String get code_details_screen_toast_success => 'QR code saved to gallery';

  @override
  String get code_details_screen_toast_error => 'Error saving QR code';

  @override
  String get code_details_screen_toast_error_link => 'Unable to open link';

  @override
  String get code_details_screen_menu_notes => 'Notes';

  @override
  String get code_details_screen_menu_delete => 'Delete';

  @override
  String get code_details_screen_notes_title => 'Add notes';

  @override
  String get code_details_screen_notes_hint => 'Enter your notes here';

  @override
  String get code_details_screen_notes_cancel => 'Cancel';

  @override
  String get code_details_screen_notes_save => 'Save';

  @override
  String get code_details_screen_delete_title => 'Delete';

  @override
  String get code_details_screen_delete_description =>
      'Are you sure you want to delete this code?';

  @override
  String get code_details_screen_delete_toast_success => 'Code deleted!';

  @override
  String get favorites_screen_tab_created => 'Created';

  @override
  String get favorites_screen_tab_scanned => 'Scanned';

  @override
  String get favorites_screen_error_state => 'Error:';

  @override
  String get favorites_screen_empty_state => 'No favorites codes';

  @override
  String get favorites_screen_empty_action => 'Create your first code';

  @override
  String get history_screen_search_label => 'Search';

  @override
  String get history_screen_filter_all => 'All';

  @override
  String get history_screen_filter_created => 'Created';

  @override
  String get history_screen_filter_scanned => 'Scanned';

  @override
  String get history_filter_sheet_title => 'Filters';

  @override
  String get history_filter_sheet_source => 'Source';

  @override
  String get history_filter_sheet_types => 'Code type';

  @override
  String get history_filter_sheet_social => 'Social';

  @override
  String get history_filter_sheet_show_results => 'Show results';

  @override
  String get history_screen_error_state => 'Error:';

  @override
  String get history_screen_delete_title => 'Delete';

  @override
  String get sync_status_offline =>
      'You are offline: showing codes saved on this device';

  @override
  String get sync_status_pending => 'Changes waiting to be synced';

  @override
  String get sync_refresh_offline => 'Can\'t refresh: no connection';

  @override
  String get history_screen_empty_state => 'No saved codes';

  @override
  String get history_screen_empty_action => 'Scan now';

  @override
  String get history_screen_empty_filtered =>
      'No results for the active filters';

  @override
  String get history_screen_clear_filters => 'Clear filters';

  @override
  String get history_screen_selected_count => 'selected';

  @override
  String get history_screen_select_all => 'Select all';

  @override
  String get history_screen_deselect_all => 'Deselect all';

  @override
  String get history_screen_delete_selected_description =>
      'Are you sure you want to delete the selected codes?';

  @override
  String history_screen_deleted_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count codes deleted',
      one: '1 code deleted',
    );
    return '$_temp0';
  }

  @override
  String get history_screen_tooltip_close_selection => 'Exit selection mode';

  @override
  String get history_screen_tooltip_clear_search => 'Clear search';

  @override
  String get history_screen_tooltip_filter => 'Filter';

  @override
  String get history_screen_tooltip_select_mode => 'Select codes';

  @override
  String get history_screen_tooltip_delete => 'Delete';

  @override
  String get history_screen_tooltip_details => 'View details';

  @override
  String get settings_title_general => 'General';

  @override
  String get settings_title_theme => 'Theme';

  @override
  String get settings_subtitle_theme_option_light => 'Light';

  @override
  String get settings_subtitle_theme_option_dark => 'Dark';

  @override
  String get settings_subtitle_theme_option_system => 'System';

  @override
  String get settings_title_language => 'Language';

  @override
  String get settings_subtitle_language_option_english => 'English';

  @override
  String get settings_subtitle_language_option_italian => 'Italian';

  @override
  String get settings_title_accent_color => 'Accent color';

  @override
  String get settings_accent_color_blue => 'Blue';

  @override
  String get settings_accent_color_green => 'Green';

  @override
  String get settings_accent_color_purple => 'Purple';

  @override
  String get settings_accent_color_red => 'Red';

  @override
  String get settings_accent_color_teal => 'Teal';

  @override
  String get settings_accent_color_orange => 'Orange';

  @override
  String get settings_accent_color_pink => 'Pink';

  @override
  String get settings_accent_color_grey => 'Grey';

  @override
  String get settings_title_scan => 'Scan';

  @override
  String get settings_title_beep => 'Beep';

  @override
  String get settings_subtile_beep => 'Enable a sound when scanning a code';

  @override
  String get settings_title_vibrate => 'Vibrate';

  @override
  String get settings_subtile_vibrate =>
      'Enable a vibration when scanning a code';

  @override
  String get settings_title_account => 'Account';

  @override
  String get settings_tile_profile => 'Profile';

  @override
  String get settings_tile_database => 'Database';

  @override
  String get settings_tile_log_out => 'Log Out';

  @override
  String get settings_tile_delete_account => 'Delete Account';

  @override
  String get settings_title_app => 'App';

  @override
  String get settings_tile_info => 'Info';

  @override
  String get settings_tile_changelog => 'Changelog';

  @override
  String get settings_tile_support => 'Support';

  @override
  String get settings_tile_share => 'Share';

  @override
  String get database_screen_title => 'Database';

  @override
  String get database_screen_account_title => 'Account Info';

  @override
  String get database_screen_account_field_name => 'Name';

  @override
  String get database_screen_account_field_email => 'Email';

  @override
  String get database_screen_account_field_date => 'Account Created';

  @override
  String get database_screen_codes_field_total_title => 'Codes Statistics';

  @override
  String get database_screen_codes_field_total_saved => 'Saved codes';

  @override
  String get database_screen_codes_field_created_title => 'Created codes';

  @override
  String get database_screen_codes_field_scanned_title => 'Scanned codes';

  @override
  String get database_screen_codes_field_standard_title => 'Standard codes';

  @override
  String get database_screen_codes_field_social_title => 'Social codes';

  @override
  String get database_screen_codes_field_empty => 'No codes available';

  @override
  String get database_screen_codes_dialog_standard => 'Standard';

  @override
  String get database_screen_codes_dialog_social => 'Social';

  @override
  String get database_screen_codes_dialog_close => 'Close';

  @override
  String get database_screen_transfer_title => 'Export and import';

  @override
  String get database_screen_documents_title => 'Documents';

  @override
  String get database_screen_documents_description =>
      'Create a file listing your codes, to read, print or share.';

  @override
  String get database_screen_backup_description =>
      'Save all your codes to a JSON file in the Download folder, to restore them later, even on another phone. Restoring a backup adds its codes to the ones you already have.';

  @override
  String get database_screen_backup_create => 'Create backup';

  @override
  String get database_screen_backup_restore => 'Restore';

  @override
  String get database_screen_pdf_download => 'PDF';

  @override
  String get database_screen_pdf_confirm => 'PDF saved in the Download folder';

  @override
  String get database_screen_pdf_error => 'Unable to generate PDF';

  @override
  String get database_screen_excel_download => 'Excel';

  @override
  String get database_screen_excel_confirm =>
      'Excel saved in the Download folder';

  @override
  String get database_screen_excel_error => 'Unable to generate Excel';

  @override
  String get database_screen_csv_download => 'CSV';

  @override
  String get database_screen_csv_confirm => 'CSV saved in the Download folder';

  @override
  String get database_screen_csv_error => 'Unable to generate CSV';

  @override
  String get database_screen_backup_title => 'Backup';

  @override
  String get database_screen_backup_last_export => 'Last backup';

  @override
  String get database_screen_backup_last_import => 'Last restore';

  @override
  String get database_screen_backup_never => 'Never';

  @override
  String get database_screen_export_success =>
      'Backup saved to the Download folder';

  @override
  String get database_screen_export_error => 'Error while creating the backup';

  @override
  String get database_screen_import_success => 'Backup restored';

  @override
  String get database_screen_import_error => 'Error while restoring the backup';

  @override
  String get database_service_codes_field_id => 'ID';

  @override
  String get database_service_codes_field_date => 'Date';

  @override
  String get database_service_codes_field_source => 'Source';

  @override
  String get database_service_codes_field_type => 'Type';

  @override
  String get database_service_codes_field_content => 'Content';

  @override
  String get database_service_codes_field_eye_color => 'Eyes color';

  @override
  String get database_service_codes_field_eye_rounded => 'Rounded eyes';

  @override
  String get database_service_codes_field_module_color => 'Modules color';

  @override
  String get database_service_codes_field_module_rounded => 'Rounded modules';

  @override
  String get database_service_codes_field_favorite => 'Preferred';

  @override
  String get database_service_codes_field_social => 'Social';

  @override
  String get database_pdf_field_user_title => 'User Information';

  @override
  String get database_pdf_field_user_id => 'User ID';

  @override
  String get database_pdf_field_user_name => 'Name';

  @override
  String get database_pdf_field_user_email => 'Email';

  @override
  String get database_pdf_field_user_date => 'Account Created';

  @override
  String get database_pdf_field_code_title => 'Codes Statistics';

  @override
  String get database_pdf_field_code_saved => 'Saved Codes';

  @override
  String get database_pdf_field_code_created => 'Created Codes';

  @override
  String get database_pdf_field_code_created_standard => 'Standard';

  @override
  String get database_pdf_field_code_created_social => 'Social';

  @override
  String get database_pdf_field_code_scanned => 'Scanned Codes';

  @override
  String get pdf_report_subtitle => 'My code collection';

  @override
  String get pdf_report_rights => 'All rights reserved.';

  @override
  String pdf_report_codes_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count codes',
      one: '1 code',
    );
    return '$_temp0';
  }

  @override
  String pdf_report_page(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get pdf_report_codes => 'Codes';

  @override
  String get pdf_report_none => 'None';

  @override
  String get pdf_report_notes => 'Notes';

  @override
  String get pdf_report_eyes => 'Eyes';

  @override
  String get pdf_report_modules => 'Modules';

  @override
  String get pdf_report_rounded => 'rounded';

  @override
  String get pdf_report_square => 'square';

  @override
  String get user_screen_title => 'Profile';

  @override
  String get user_screen_logout_button => 'Log Out';

  @override
  String get info_screen_title => 'Info';

  @override
  String get info_screen_tagline => 'Scan, create and keep your codes';

  @override
  String get info_screen_version_text => 'Version';

  @override
  String get info_screen_about_title => 'What is QRation';

  @override
  String get info_screen_about_text =>
      'QRation lets you scan and create QR codes and barcodes and keeps them in your personal account, always at hand. Every code comes with the action that fits its type: open a link, add a contact or an event, connect to a Wi-Fi network and much more.';

  @override
  String get info_screen_origin_description =>
      'The name blends \'QR\' and \'Creation\', the two things the app does: scanning and creating QR codes.';

  @override
  String get info_screen_features_title => 'Features';

  @override
  String get info_screen_feature_scan_title => 'Scan';

  @override
  String get info_screen_feature_scan_text =>
      'QR codes and barcodes from the camera or from an image in your gallery.';

  @override
  String get info_screen_feature_create_title => 'Create';

  @override
  String get info_screen_feature_create_text =>
      'Codes for links, Wi-Fi, contacts, events and socials, with your own colors and shapes.';

  @override
  String get info_screen_feature_library_title => 'Organize';

  @override
  String get info_screen_feature_library_text =>
      'History and favorites synced with your account, with search and filters.';

  @override
  String get info_screen_feature_export_title => 'Export';

  @override
  String get info_screen_feature_export_text =>
      'Your codes as PDF, Excel or CSV, plus JSON backup and restore.';

  @override
  String get info_screen_links_title => 'Useful links';

  @override
  String get info_screen_link_source => 'Source code';

  @override
  String get info_screen_link_project => 'Project page';

  @override
  String get info_screen_link_share => 'Share QRation';

  @override
  String info_screen_share_text(String url) {
    return 'Try QRation, to scan and create QR codes and barcodes: $url';
  }

  @override
  String get info_screen_link_contact => 'Contact me';

  @override
  String get info_screen_link_licenses => 'Open source licenses';

  @override
  String get info_screen_link_error => 'Couldn\'t open the link';

  @override
  String get info_screen_link_intro => 'Introduction';

  @override
  String info_screen_made_by(String name) {
    return 'Designed and developed by $name';
  }

  @override
  String get policy_screen_title => 'Privacy Policy';

  @override
  String get policy_screen_intro =>
      'This policy explains which data QRation processes, why, and how you can manage it. QRation shows no ads, uses no analytics tools and does not sell or share your data.';

  @override
  String policy_screen_updated(String date) {
    return 'Last updated: $date';
  }

  @override
  String get policy_screen_online => 'Online version';

  @override
  String get policy_section_controller_title => 'Data controller';

  @override
  String policy_section_controller_text(String name, String email) {
    return 'The controller is the app developer, $name. For any privacy request you can write to $email.';
  }

  @override
  String get policy_section_data_title => 'Data we collect';

  @override
  String get policy_section_data_text =>
      '• Account: email, name and registration date. With Google sign-in we receive the name, email and profile photo of your Google account. Your password is handled by Firebase Authentication and is never visible to the developer.\n• Codes: for each scanned or created code we save its content (which may include personal data such as contacts, locations, events or Wi-Fi passwords), type, date, source (scanned or created), favorite flag, notes, graphic style and linked social network. The logo chosen for a code stays on your device: only the file path is saved to your account.\n• On your device: preferences such as language, theme and accent color, scanner sound and vibration, “remember me”, the screens and release notes you have already seen and the date of your last backup.';

  @override
  String get policy_section_use_title => 'How we use data';

  @override
  String get policy_section_use_text =>
      'Data is used only to make the app work: sign you in, save and sync your codes, show them in History and Favorites and generate the files you export. We do not use data for profiling or advertising, and the app sends no automatic crash reports.';

  @override
  String get policy_section_storage_title => 'Where it is stored';

  @override
  String get policy_section_storage_text =>
      'Account and codes are stored on Google Firebase (Authentication and Cloud Firestore), services by Google LLC that may process data outside the European Union with the safeguards set out in their terms. Your data is tied to your account and is not visible to other users. To allow offline use, a copy of your codes is also kept on your device. The map used to pick a location loads its images from OpenStreetMap, which receives your device\'s IP address but no account data.';

  @override
  String get policy_section_device_title => 'On-device processing';

  @override
  String get policy_section_device_text =>
      'Code reading, from the camera or from a gallery image, runs entirely on your phone: images are not sent to external services. Generated QR codes and the PDF, Excel, CSV and JSON files you export are also created on your device and shared only if you choose to. Code actions (adding a contact or a calendar event, joining a Wi-Fi network, opening a link or a map) start only when you tap them; links and maps open in external apps, which follow their own privacy policies.';

  @override
  String get policy_section_permissions_title => 'Permissions';

  @override
  String get policy_section_permissions_text =>
      '• Camera: to scan codes.\n• Photos and storage: to pick an image to scan or a code logo, and to save QR codes to the gallery and exported files to the Downloads folder.\n• Contacts: to save the contact read from a code to your address book; your address book is never read or sent.\n• Location: declared by the Wi-Fi library, which needs it on some Android versions to join the network of a Wi-Fi code. The app never reads, saves or sends your location: you pick the point of a location code by tapping the map.\n• Wi-Fi and network: to join the network of a Wi-Fi code and check the connection status.\n• Internet: to sync your account and codes.';

  @override
  String get policy_section_retention_title => 'Retention and deletion';

  @override
  String get policy_section_retention_text =>
      'We keep your account and codes as long as your account exists; you can delete single codes at any time from History. From Settings > Profile > Delete account you can delete the account and all codes; you can export a copy first from Settings > Database. Preferences and logos on your device are removed when you uninstall the app.';

  @override
  String get policy_section_rights_title => 'Your rights';

  @override
  String get policy_section_rights_text =>
      'You can access and export your data (PDF, Excel, CSV and JSON), erase it by deleting single codes or your whole account, and ask for corrections or any information by writing to the controller. You can also lodge a complaint with the data protection authority of your country.';

  @override
  String get policy_section_children_title => 'Children';

  @override
  String get policy_section_children_text =>
      'QRation is not intended for children under 14 and does not knowingly collect their data.';

  @override
  String get policy_section_changes_title => 'Changes';

  @override
  String get policy_section_changes_text =>
      'If this policy changes, the new version will be available in the app and online, with its update date.';

  @override
  String get support_screen_title => 'Support';

  @override
  String get support_screen_contacts_text => 'Contact Us';

  @override
  String get support_screen_contacts_decription =>
      'For any problems or questions, write to:';

  @override
  String get support_screen_contacts_info => 'ndn21dev@gmail.com';

  @override
  String get support_screen_faq_text => 'FAq';

  @override
  String get support_screen_faq_decription =>
      'Find answers to the most frequently asked questions.';

  @override
  String get support_screen_faq_q1 => 'How to scan a QR code?';

  @override
  String get support_screen_faq_a1 =>
      'Tap \'Scan\' in the bottom bar and point the camera at the code, or pick an image from the gallery: the code is read and saved to History automatically.';

  @override
  String get support_screen_faq_q2 => 'How to create a QR code?';

  @override
  String get support_screen_faq_a2 =>
      'Tap \'Create\' in the bottom bar, choose the code type, fill in the required data and customize its style if you like, then generate the code.';

  @override
  String get support_screen_faq_q3 => 'How to delete a QR code?';

  @override
  String get support_screen_faq_a3 =>
      'In History, long-press a code (or tap the trash icon at the top) to start selecting, choose the codes and tap the trash icon in the selection bar. You can also delete a single code from its detail screen.';

  @override
  String get support_screen_faq_q4 => 'Can I save codes in a favorites list?';

  @override
  String get support_screen_faq_a4 =>
      'Yes, you can add codes to your favorites by clicking on the heart-shaped icon on the code detail screen.';

  @override
  String get support_screen_faq_q5 =>
      'Can I download a file containing all saved codes?';

  @override
  String get support_screen_faq_a5 =>
      'Yes, from Settings > Database you can export all your codes as PDF, Excel, CSV or JSON. A JSON backup can be imported again later.';

  @override
  String get support_screen_faq_q7 =>
      'What can I do if the app doesn\'t work properly?';

  @override
  String get support_screen_faq_a7 =>
      'If you encounter problems, try restarting the app. If the problem persists, contact technical support through the \'Contact Us\' section.';

  @override
  String get support_screen_documentation_text => 'Documentation';

  @override
  String get support_screen_documentation_decription =>
      'See the full documentation for more details.';

  @override
  String get support_screen_documentation_info =>
      'Go to the documentation on GitHub';

  @override
  String get delete_title => 'Delete Account';

  @override
  String get delete_d_title => 'Delete';

  @override
  String get delete_reauth_title => 'Confirm it\'s you';

  @override
  String get delete_reauth_message =>
      'Enter your password to delete your account.';

  @override
  String get delete_reauth_wrong_password => 'Wrong password. Try again.';

  @override
  String get delete_d_description =>
      'Your account and all the codes saved to it will be permanently deleted. This action cannot be undone.';

  @override
  String get custom_picker_field_date_text => 'Select Date';

  @override
  String get custom_picker_field_time_text => 'Select Time';

  @override
  String get custom_delete_dialog_confirm => 'Delete';

  @override
  String get custom_delete_dialog_cancel => 'Cancel';

  @override
  String get full_screen_map_title => 'Select the position';

  @override
  String get discard_dialog_title => 'Discard changes?';

  @override
  String get discard_dialog_message => 'All entered information will be lost.';

  @override
  String get discard_dialog_confirm => 'Discard';

  @override
  String get discard_dialog_cancel => 'Keep editing';

  @override
  String get code_type_text_text => 'Text';

  @override
  String get code_type_text_url => 'URL';

  @override
  String get code_type_text_email => 'Email';

  @override
  String get code_type_text_phone => 'Phone';

  @override
  String get code_type_text_sms => 'SMS';

  @override
  String get code_type_text_contact => 'Contact';

  @override
  String get code_type_text_location => 'Location';

  @override
  String get code_type_text_wifi => 'Wi-Fi';

  @override
  String get code_type_text_event => 'Event';

  @override
  String get code_type_text_product => 'Product';

  @override
  String get code_type_text_isbn => 'ISBN';

  @override
  String get code_type_text_license => 'License';

  @override
  String get code_type_text_unknown => 'Unknown';

  @override
  String get app_error_state_retry => 'Retry';

  @override
  String get database_screen_load_error =>
      'Unable to load your data. Please try again.';

  @override
  String get code_scanner_screen_permission_error =>
      'Camera access is required to scan codes.';

  @override
  String get changelog_dialog_title => 'What\'s new';

  @override
  String get changelog_dialog_close => 'Close';

  @override
  String get changelog_section_added => 'New';

  @override
  String get changelog_section_improved => 'Improvements';

  @override
  String get changelog_section_fixed => 'Fixes';

  @override
  String get changelog_section_security => 'Security';

  @override
  String get changelog_v2_0_0_bullet_1 =>
      'Scanner: it is the first screen at launch and has a new look (torch with state, animated scan line, dimmed outer area, touch feedback). A loading indicator appears after a scan and the same code can be scanned again without restarting the app. Fixed the scanner getting stuck after the first scan, when offline or when sound and vibration failed to play.';

  @override
  String get changelog_v2_0_0_bullet_2 =>
      'Creating codes: Home opens code creation directly, the preview updates live for every type (socials included) and you can put a logo in the middle of the QR. QR codes with a logo saved as images are recognized, and the map for picking a location no longer asks for the location permission.';

  @override
  String get changelog_v2_0_0_bullet_3 =>
      'History and Favorites: cards share the same style, filters are in a single panel showing how many are active, and search is smoother. Long-press a code to select several and delete them with a single Trash button. Pull down to refresh, with a notice when you are offline. Empty screens suggest what to do, and no black screen is left after a deletion.';

  @override
  String get changelog_v2_0_0_bullet_4 =>
      'Code details: new layout with labeled quick actions, an animated opening from the list and notes in a bottom panel (which previously could fail to open).';

  @override
  String get changelog_v2_0_0_bullet_5 =>
      'Database and export: new page with clearer statistics and every export and the backup gathered in a single section, with explained buttons. PDF, Excel, CSV and JSON backups are also saved to the Download folder, and the date of the last backup is shown. The exported PDF has a new look: a cover, an account and statistics summary and the codes as compact cards, about 5 per page instead of one. Fixed the permission error when exporting and an overflow in the statistics.';

  @override
  String get changelog_v2_0_0_bullet_6 =>
      'Account: Google sign-in uses the new Android account picker and is also available from the sign-up screen. With Google the session always stays active and is restored at launch, even offline. Account details and account deletion are now in Profile, reachable from Settings.';

  @override
  String get changelog_v2_0_0_bullet_7 =>
      'Settings: pick the main color among 8 palettes and a light, dark or system theme, with new segmented buttons. The chosen language applies from launch, scan sound and vibration take effect immediately, the Changelog shows what\'s new after every update and Share sends the link to the project on GitHub.';

  @override
  String get changelog_v2_0_0_bullet_8 =>
      'Look and feel: new app logo and icon (with Android 13+ themed icons), consistently redesigned screens, a new Info screen, lighter bold text and a single scale for text sizes and corners.';

  @override
  String get changelog_v2_0_0_bullet_9 =>
      'Accessibility: higher-contrast secondary text in the light theme, touch targets of at least 48 dp, screens that adapt to a larger system text size and labels for screen readers. The onboarding \"Skip\" button is now translated.';

  @override
  String get changelog_v2_0_0_bullet_10 =>
      'Privacy and performance: privacy policy readable in the app even offline, faster startup, updated scanning and QR generation engines and the latest Firebase libraries.';

  @override
  String get changelog_v2_0_0_bullet_11 =>
      'Your profile and saved codes can only be accessed from your own account.';

  @override
  String get changelog_v2_0_0_bullet_12 =>
      'Account deletion now asks for confirmation in a simple dialog straight from the Profile, instead of a separate screen. If deletion fails, an error message is shown.';

  @override
  String get changelog_v2_0_0_bullet_13 =>
      'The Profile no longer shows the technical account ID.';

  @override
  String get changelog_v2_0_0_bullet_14 =>
      'Restoring a backup is safer: a selected file can no longer be used to reach other files on the device.';

  @override
  String get changelog_v2_0_0_bullet_15 =>
      'Connecting to a Wi-Fi code\'s network now shows an error message when the connection fails, instead of always confirming it.';

  @override
  String get changelog_v2_0_0_bullet_16 =>
      'The Wi-Fi password is no longer written to the app logs when connecting to a network.';

  @override
  String get changelog_v2_0_0_bullet_17 =>
      'Login and sign-up show the minimum age and a link to the privacy policy, which you can read before creating an account.';

  @override
  String get changelog_v2_0_0_bullet_18 =>
      'In the Info screen, a message tells you when a link can\'t be opened, and the email to the developer comes with the subject already filled in.';

  @override
  String get changelog_v2_0_0_bullet_19 =>
      'Signed-in users no longer see the introduction again at startup.';

  @override
  String get changelog_v2_0_0_bullet_20 =>
      'Deleting your account now asks you to confirm it\'s you first, so the deletion can\'t stop halfway and leave an empty account behind.';

  @override
  String get changelog_v2_0_0_bullet_21 =>
      'The app no longer sends crash reports: your data is used only to sign you in and sync your codes.';

  @override
  String get changelog_v2_0_0_bullet_22 =>
      'You can replay the introduction at any time from Info.';

  @override
  String get changelog_v2_0_0_bullet_23 =>
      'A new five-page introduction shows what you can do with QRation, with text that is easier to read on every page.';

  @override
  String get changelog_v2_0_1_bullet_1 =>
      'The Info screen opens the QRation project page and lets you share the app with a link.';

  @override
  String get changelog_v2_0_1_bullet_2 =>
      'Text now uses the right weights of the font: titles and labels look as designed, and bold text in the app and in the PDF export is easier to read.';

  @override
  String get changelog_v2_0_1_bullet_3 =>
      'The \"What\'s new\" window shows only the notes of the versions you haven\'t seen yet, even if you skipped an update.';

  @override
  String get changelog_v2_0_1_bullet_4 =>
      'The app no longer declares permissions it does not use (biometrics and system settings).';
}
