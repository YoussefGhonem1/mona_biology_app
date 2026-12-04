import 'package:flutter/material.dart';
import 'package:mona_biology_app/core/theme/app_palette.dart';
import 'package:mona_biology_app/core/theme/app_spacing.dart';
import 'package:mona_biology_app/core/widgets/app_chips.dart';

/// شريط رسالة داخل الشاشة (خطأ، تنبيه، معلومة).
class AppBanner extends StatelessWidget {
  const new({required this.message, this.tone = AppTone.info, super.key});

  final String message;
  final AppTone tone;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final (Color background, Color foreground, IconData icon) = switch (tone) {
      AppTone.danger => (p.dangerContainer, p.danger, Icons.error_outline),
      AppTone.warning => (p.warningContainer, p.secondary, Icons.info_outline),
      AppTone.success => (
        p.successContainer,
        p.success,
        Icons.check_circle_outline,
      ),
      AppTone.info => (
        p.primaryContainer,
        p.onPrimaryContainer,
        Icons.info_outline,
      ),
      AppTone.neutral => (
        p.surfaceContainer,
        p.textSecondary,
        Icons.info_outline,
      ),
    };

    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Icon(icon, size: AppSizes.iconMd, color: foreground),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
