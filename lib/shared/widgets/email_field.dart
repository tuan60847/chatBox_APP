import 'package:chatappmobile/core/utils/validators.dart';
import 'package:chatappmobile/l10n/app_localizations.dart';
import 'package:chatappmobile/shared/components/input_field.dart';
import 'package:flutter/material.dart';

class EmailField extends StatelessWidget {
  const EmailField({super.key, required this.controller, this.label});

  final TextEditingController controller;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return InputField(
      label: label ?? l10n.email,
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      validator: Validators(l10n).email,
    );
  }
}
