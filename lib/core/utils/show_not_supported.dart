import 'package:flutter/material.dart';
import 'package:chatappmobile/l10n/app_localizations.dart';

void showNotSupported(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;

  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(l10n.featureNotSupported)));
}
