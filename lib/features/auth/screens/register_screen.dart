import 'package:chatappmobile/core/constants/app_collors.dart';
import 'package:chatappmobile/core/constants/app_constants.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/core/utils/map_dio_error_to_message.dart';
import 'package:chatappmobile/core/utils/validators.dart';
import 'package:chatappmobile/features/auth/providers/auth_controller.dart';
import 'package:chatappmobile/features/auth/widgets/auth_widgets.dart';
import 'package:chatappmobile/l10n/app_localizations.dart';
import 'package:chatappmobile/shared/components/input_field.dart';
import 'package:chatappmobile/shared/widgets/email_field.dart';
import 'package:chatappmobile/shared/widgets/password_field.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  bool _isLoading = false;
  bool _agreed = false;
  String? _error;

  @override
  void dispose() {
    _fullName.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isLoading || !_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);
    if (!_agreed) {
      setState(() => _error = l10n.mustAgreeTerms);
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      await ref
          .read(authControllerProvider.notifier)
          .register(
            // Backend đang nhận trường `username`, gửi email vào đó.
            username: _email.text.trim(),
            fullName: _fullName.text.trim(),
            password: _password.text,
          );
      // Router tự chuyển sang màn Thiết lập hồ sơ.
    } on DioException catch (e) {
      _showError(mapDioErrorToMessage(e, l10n));
    } catch (e) {
      debugPrint('Lỗi đăng ký: $e');
      _showError(l10n.unknownError);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    if (mounted) setState(() => _error = message);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final validators = Validators(l10n);
    return AuthLayout(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            tooltip: l10n.back,
            style: IconButton.styleFrom(backgroundColor: AppColors.inputFill),
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/login'),
          ),
        ),
        const SizedBox(height: 12),
        Text(l10n.createAccount, style: AppTextStyles.headlineLG),
        const SizedBox(height: 4),
        Text(l10n.registerSubtitle, style: AppTextStyles.bodyMD),
        const Spacer(),
        const SizedBox(height: 32),
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_error != null) ...[
                ErrorBanner(message: _error!),
                const SizedBox(height: 16),
              ],
              InputField(
                label: l10n.fullName,
                controller: _fullName,
                keyboardType: TextInputType.name,
                validator: validators.required,
              ),
              const SizedBox(height: 14),
              EmailField(label: l10n.workEmail, controller: _email),
              const SizedBox(height: 14),
              PasswordField(
                controller: _password,
                validator: validators.newPassword,
              ),
              const SizedBox(height: 14),
              PasswordField(
                label: l10n.confirmPassword,
                controller: _confirm,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                validator: (value) =>
                    value == _password.text ? null : l10n.passwordMismatch,
              ),
              const SizedBox(height: 12),
              CheckboxListTile(
                value: _agreed,
                onChanged: (value) => setState(() => _agreed = value ?? false),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text(
                  l10n.agreeTerms(AppConstants.appName),
                  style: AppTextStyles.bodySM,
                ),
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                label: l10n.register,
                loadingLabel: l10n.registering,
                isLoading: _isLoading,
                onPressed: _submit,
              ),
            ],
          ),
        ),
        const Spacer(),
        AuthFooter(
          question: l10n.haveAccount,
          action: l10n.login,
          onTap: _isLoading ? null : () => context.go('/login'),
        ),
      ],
    );
  }
}
