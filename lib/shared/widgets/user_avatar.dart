import 'package:chatappmobile/core/constants/app_colors.dart';
import 'package:chatappmobile/core/constants/app_text_styles.dart';
import 'package:chatappmobile/core/utils/string_formatter.dart';
import 'package:flutter/material.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.name,
    this.radius = 22,
    this.isOnline = false,
  });

  final String name;
  final double radius;
  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    final dot = radius * 0.5;
    return Stack(
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: AppColors.secondaryContainer,
          child: Text(
            name.trim().isEmpty
                ? '?'
                : vietTat(name.trim().replaceAll(RegExp(r'\s+'), ' ')),
            style: AppTextStyles.labelLG.copyWith(
              color: AppColors.primary,
              fontSize: radius * 0.65,
            ),
          ),
        ),
        if (isOnline)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: dot,
              height: dot,
              decoration: BoxDecoration(
                color: AppColors.success,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surface, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}
