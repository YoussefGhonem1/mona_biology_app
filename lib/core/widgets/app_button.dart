import 'package:flutter/material.dart';
import 'package:mona_biology_app/core/theme/app_palette.dart';
import 'package:mona_biology_app/core/theme/app_spacing.dart';

enum AppButtonVariant { primary, secondary, danger, text }

class AppButton extends StatelessWidget {
  const new({
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.expand = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool expand;

  static void _noop() {}

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final minimumSize = expand ? null : const Size(0, AppSizes.buttonHeight);
    // أثناء التحميل الزر يفضل بنفس شكله لكن بيتجاهل الضغط.
    final onTap = isLoading ? _noop : onPressed;
    final content = _content(_foreground(p));

    switch (variant) {
      case AppButtonVariant.primary:
        return FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(minimumSize: minimumSize),
          child: content,
        );
      case AppButtonVariant.secondary:
        return OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(minimumSize: minimumSize),
          child: content,
        );
      case AppButtonVariant.danger:
        return OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            minimumSize: minimumSize,
            foregroundColor: p.danger,
            side: BorderSide(color: p.danger),
          ),
          child: content,
        );
      case AppButtonVariant.text:
        return TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(minimumSize: minimumSize),
          child: content,
        );
    }
  }

  Color _foreground(AppPalette p) => switch (variant) {
    AppButtonVariant.primary => p.onPrimary,
    AppButtonVariant.danger => p.danger,
    AppButtonVariant.secondary || AppButtonVariant.text => p.primary,
  };

  Widget _content(Color foreground) {
    if (isLoading) {
      return SizedBox(
        width: AppSizes.iconMd,
        height: AppSizes.iconMd,
        child: CircularProgressIndicator(strokeWidth: 2, color: foreground),
      );
    }
    if (icon == null) return Text(label);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: AppSizes.iconMd),
        const SizedBox(width: AppSpacing.sm),
        Text(label),
      ],
    );
  }
}
