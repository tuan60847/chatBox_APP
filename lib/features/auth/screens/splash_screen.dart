import 'package:chatappmobile/core/constants/app_collors.dart';
import 'package:chatappmobile/core/constants/app_constants.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/core/values/app_assets.dart';
import 'package:chatappmobile/features/auth/providers/auth_controller.dart';
import 'package:chatappmobile/features/auth/widgets/auth_widgets.dart';
import 'package:chatappmobile/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final auth = ref.watch(authControllerProvider);
    final hasError = auth.hasError && !auth.isLoading;

    return AuthLayout(
      children: [
        const Spacer(),
        Center(
          child: SvgPicture.asset(
            AppAssets.logo,
            height: 120,
            semanticsLabel: 'Logo',
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          AppConstants.appName,
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineLG,
        ),
        const Spacer(),
        if (hasError) ...[
          ErrorBanner(message: l10n.cannotConnect),
          const SizedBox(height: 16),
          PrimaryButton(
            label: l10n.retry,
            onPressed: () => ref.invalidate(authControllerProvider),
          ),
        ] else
          const Center(
            child: SizedBox.square(
              dimension: 28,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: AppColors.primary,
              ),
            ),
          ),
        const SizedBox(height: 32),
      ],
    );
  }
}
