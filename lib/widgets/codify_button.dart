import 'dart:async';

import 'package:flutter/material.dart';

import '../data/codify_settings.dart';
import '../theme/app_colors.dart';

class CodifyButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;

  const CodifyButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: isLoading || onPressed == null
            ? null
            : () {
                unawaited(CodifySettingsController.instance.playClick());
                onPressed!();
              },
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.softWhite,
                ),
              )
            : Text(text),
      ),
    );
  }
}
