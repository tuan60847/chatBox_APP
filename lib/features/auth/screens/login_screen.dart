import 'package:chatappmobile/core/constants/app_colors.dart';
import 'package:chatappmobile/core/constants/app_constants.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/core/utils/map_dio_error_to_message.dart';
import 'package:chatappmobile/core/utils/validators.dart';
import 'package:chatappmobile/core/values/app_assets.dart';
import 'package:chatappmobile/features/auth/providers/auth_controller.dart';
import 'package:chatappmobile/features/auth/widgets/auth_widgets.dart';
import 'package:chatappmobile/l10n/app_localizations.dart';
import 'package:chatappmobile/shared/widgets/email_field.dart';
import 'package:chatappmobile/shared/widgets/password_field.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _isLoading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isLoading || !_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context);
    FocusScope.of(context).unfocus();
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      // await ref
      //     .read(authControllerProvider.notifier)
      //     .login(_email.text.trim(), _password.text);
      await ref.read(authControllerProvider.notifier).loginDemo();
      // Router tự chuyển trang khi đăng nhập thành công.
    } on DioException catch (e) {
      _showError(
        e.response?.statusCode == 401
            ? l10n.wrongCredentials
            : mapDioErrorToMessage(e, l10n),
      );
    } catch (e) {
      debugPrint('Lỗi đăng nhập: $e');
      _showError(l10n.unknownError);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    if (mounted) setState(() => _error = message);
  }

  void _forgotPassword() {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.comingSoon)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final validators = Validators(l10n);
    return AuthLayout(
      children: [
        const SizedBox(height: 32),
        Center(
          child: SvgPicture.asset(
            AppAssets.logo,
            height: 88,
            semanticsLabel: 'Logo',
          ),
        ),
        const SizedBox(height: 24),
        Text(
          AppConstants.appName,
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineLG,
        ),
        const SizedBox(height: 4),
        Text(
          l10n.loginSubtitle,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMD,
        ),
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
              EmailField(controller: _email),
              const SizedBox(height: 16),
              PasswordField(
                controller: _password,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                validator: validators.required,
                trailing: GestureDetector(
                  onTap: _forgotPassword,
                  child: Text(
                    l10n.forgotPassword,
                    style: AppTextStyles.labelMD.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: l10n.login,
                loadingLabel: l10n.loggingIn,
                isLoading: _isLoading,
                onPressed: _submit,
              ),
            ],
          ),
        ),
        const Spacer(flex: 2),
        AuthFooter(
          question: l10n.noAccount,
          action: l10n.registerNow,
          onTap: _isLoading ? null : () => context.go('/login/register'),
        ),
      ],
    );
  }
}
