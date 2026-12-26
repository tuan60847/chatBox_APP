import 'package:chatappmobile/core/constants/app_collors.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/core/utils/validators.dart';
import 'package:chatappmobile/features/auth/providers/auth_controller.dart';
import 'package:chatappmobile/features/auth/widgets/auth_widgets.dart';
import 'package:chatappmobile/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Mới làm giao diện: chưa lưu tên, chức danh và ảnh lên server.
class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _displayName;
  final _jobTitle = TextEditingController();

  @override
  void initState() {
    super.initState();
    _displayName = TextEditingController(
      text: ref.read(authControllerProvider).value?.fullName ?? '',
    );
  }

  @override
  void dispose() {
    _displayName.dispose();
    _jobTitle.dispose();
    super.dispose();
  }

  /// Chữ cái đầu của hai từ cuối: "Đặng Hoàng Nam" -> "HN".
  String _initials(String name) {
    final words = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    final lastTwo = words.length > 2 ? words.sublist(words.length - 2) : words;
    return lastTwo.map((w) => w.characters.first).join().toUpperCase();
  }

  void _pickAvatar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tính năng đang được phát triển')),
    );
  }

  void _finish() {
    if (!_formKey.currentState!.validate()) return;
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      children: [
        const SizedBox(height: 16),
        const Text(
          'Thiết lập hồ sơ',
          textAlign: TextAlign.center,
          style: AppTextStyles.headlineLG,
        ),
        const SizedBox(height: 4),
        const Text(
          'Hoàn thiện thông tin để đồng nghiệp dễ dàng nhận ra bạn',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMD,
        ),
        const Spacer(),
        const SizedBox(height: 24),
        Center(
          child: Stack(
            children: [
              CircleAvatar(
                radius: 56,
                backgroundColor: AppColors.secondaryContainer,
                child: ValueListenableBuilder(
                  valueListenable: _displayName,
                  builder: (_, value, _) => Text(
                    _initials(value.text),
                    style: AppTextStyles.headlineLG.copyWith(
                      color: AppColors.secondary,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: IconButton.filled(
                  tooltip: 'Chọn ảnh',
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.surface, width: 3),
                  ),
                  icon: const Icon(Icons.camera_alt_outlined, size: 18),
                  onPressed: _pickAvatar,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Center(
          child: TextButton(
            onPressed: _pickAvatar,
            child: const Text('Tải ảnh đại diện', style: AppTextStyles.labelMD),
          ),
        ),
        const SizedBox(height: 16),
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LabeledField(
                label: 'Tên hiển thị',
                controller: _displayName,
                validator: Validators(AppLocalizations.of(context)).required,
              ),
              const SizedBox(height: 16),
              LabeledField(
                label: 'Chức danh',
                controller: _jobTitle,
                textInputAction: TextInputAction.done,
              ),
            ],
          ),
        ),
        const Spacer(),
        const SizedBox(height: 24),
        PrimaryButton(label: 'Hoàn tất', onPressed: _finish),
      ],
    );
  }
}
