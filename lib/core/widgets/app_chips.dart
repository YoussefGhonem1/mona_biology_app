import 'package:flutter/material.dart';
import 'package:mona_biology_app/core/theme/app_palette.dart';
import 'package:mona_biology_app/core/theme/app_spacing.dart';

enum AppTone { neutral, success, warning, danger, info }

/// شارة حالة (مشترك، منتهي، ناجح...).
class AppStatusChip extends StatelessWidget {
  const new({
    required this.label,
    this.tone = AppTone.neutral,
    this.icon,
    super.key,
  });

  final String label;
  final AppTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final (Color background, Color foreground) = switch (tone) {
      AppTone.neutral => (p.surfaceContainer, p.textSecondary),
      AppTone.success => (p.successContainer, p.success),
      AppTone.warning => (p.warningContainer, p.secondary),
      AppTone.danger => (p.dangerContainer, p.danger),
      AppTone.info => (p.primaryContainer, p.onPrimaryContainer),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: AppSizes.iconSm, color: foreground),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: foreground),
            ),
          ],
        ),
      ),
    );
  }
}

/// فلتر قابل للاختيار (الكل، قيد الدراسة...).
class AppFilterChip extends StatelessWidget {
  const new({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final borderColor = selected ? p.primary : p.outlineVariant;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? p.primary : p.card,
        shape: StadiumBorder(side: BorderSide(color: borderColor)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge
                  ?.copyWith(color: selected ? p.onPrimary : p.textPrimary),
            ),
          ),
        ),
      ),
    );
  }
}
