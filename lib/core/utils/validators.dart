import 'package:chatappmobile/l10n/app_localizations.dart';

class Validators {
  Validators(this.l10n);

  final AppLocalizations l10n;

  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  String? required(String? value) =>
      (value == null || value.trim().isEmpty) ? l10n.requiredField : null;

  String? email(String? value) {
    final error = required(value);
    if (error != null) return error;
    return _email.hasMatch(value!.trim()) ? null : l10n.invalidEmail;
  }

  /// Dùng khi đăng ký: ít nhất 8 ký tự, có cả chữ và số.
  String? newPassword(String? value) {
    final text = value ?? '';
    final isStrong =
        text.length >= 8 &&
        RegExp(r'\p{L}', unicode: true).hasMatch(text) &&
        RegExp(r'[0-9]').hasMatch(text);
    return isStrong ? null : l10n.weakPassword;
  }
}
