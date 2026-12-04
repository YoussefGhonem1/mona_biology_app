import 'package:flutter/material.dart';
import 'package:mona_biology_app/core/constants/app_strings.dart';
import 'package:mona_biology_app/core/theme/app_palette.dart';
import 'package:mona_biology_app/core/theme/app_spacing.dart';
import 'package:mona_biology_app/core/widgets/app_button.dart';

class AppStateView extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final text = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: AppSizes.iconXl, color: p.textSecondary),
            const SizedBox(height: AppSpacing.lg),
            Text(title, style: text.titleMedium, textAlign: TextAlign.center),
            if (message != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                message!,
                style: text.bodyMedium?.copyWith(color: p.textSecondary),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: actionLabel!,
                onPressed: onAction,
                expand: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AppErrorView extends StatelessWidget {
  const new({
    this.message = AppStrings.errorGeneric,
    this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return AppStateView(
      icon: Icons.error_outline,
      title: AppStrings.errorTitle,
      message: message,
      actionLabel: onRetry == null ? null : AppStrings.retry,
      onAction: onRetry,
    );
  }
}

class AppOfflineView extends StatelessWidget {
  const new({this.onRetry, super.key});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return AppStateView(
      icon: Icons.wifi_off_outlined,
      title: AppStrings.offlineTitle,
      message: AppStrings.offlineMessage,
      actionLabel: onRetry == null ? null : AppStrings.retry,
      onAction: onRetry,
    );
  }
}

class AppEmptyView extends StatelessWidget {
  const new({
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return AppStateView(
      icon: Icons.inbox_outlined,
      title: title,
      message: message,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }
}

/// هيكل تحميل بسيط. لاحقًا ممكن نبدله بـ skeletonizer لو عايزين حركة.
class AppLoadingView extends StatelessWidget {
  const new({this.itemCount = 4, super.key});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.pageMargin),
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (_, _) => DecoratedBox(
        decoration: BoxDecoration(
          color: p.surfaceContainer,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: const SizedBox(height: AppSizes.skeletonItem),
      ),
    );
  }
}
