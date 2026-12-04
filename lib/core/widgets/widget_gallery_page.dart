import 'package:flutter/material.dart';
import 'package:mona_biology_app/core/theme/app_spacing.dart';
import 'package:mona_biology_app/core/theme/theme_mode_notifier.dart';
import 'package:mona_biology_app/core/widgets/widgets.dart';

class WidgetGalleryPage extends StatefulWidget {
  const new({super.key});

  @override
  State<WidgetGalleryPage> createState() => _WidgetGalleryPageState();
}

class _WidgetGalleryPageState extends State<WidgetGalleryPage> {
  int _filter = 0;
  int _tab = 0;

  void _toggleTheme() {
    themeModeNotifier.value = themeModeNotifier.value == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: AppSpacing.lg);
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppTopBar(
        title: 'معرض المكونات',
        showBack: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6_outlined),
            onPressed: _toggleTheme,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        children: [
          Text('الأزرار', style: text.headlineMedium),
          gap,
          AppButton(label: 'ابدأ المذاكرة', onPressed: () {}),
          gap,
          AppButton(
            label: 'تحميل الملخص',
            icon: Icons.menu_book_outlined,
            variant: AppButtonVariant.secondary,
            onPressed: () {},
          ),
          gap,
          AppButton(label: 'جاري الحفظ', isLoading: true, onPressed: () {}),
          gap,
          const AppButton(label: 'معطّل', onPressed: null),
          gap,
          AppButton(
            label: 'تسجيل الخروج',
            variant: AppButtonVariant.danger,
            onPressed: () {},
          ),
          gap,
          AppButton(
            label: 'نسيت كلمة المرور؟',
            variant: AppButtonVariant.text,
            onPressed: () {},
          ),
          gap,
          Text('الحقول', style: text.headlineMedium),
          gap,
          const AppTextField(label: 'رقم الموبايل', hint: '01xxxxxxxxx'),
          gap,
          const AppTextField(label: 'كلمة المرور', obscureText: true),
          gap,
          const AppTextField(label: 'رقم ولي الأمر', errorText: 'رقم غير صحيح'),
          gap,
          Text('الكروت والتقدم', style: text.headlineMedium),
          gap,
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('التقدم الأسبوعي', style: text.titleMedium),
                const SizedBox(height: AppSpacing.md),
                const AppProgressBar(value: 0.78),
              ],
            ),
          ),
          gap,
          Text('الشارات والفلاتر', style: text.headlineMedium),
          gap,
          const Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              AppStatusChip(label: 'مشترك', tone: AppTone.success),
              AppStatusChip(
                label: 'مقفول باشتراك',
                tone: AppTone.warning,
                icon: Icons.lock_outline,
              ),
              AppStatusChip(label: 'منتهي', tone: AppTone.danger),
              AppStatusChip(label: 'الرتبة الثالثة', tone: AppTone.info),
              AppStatusChip(label: 'عادي'),
            ],
          ),
          gap,
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final (i, label) in [
                'الكل',
                'قيد الدراسة',
                'مكتملة',
              ].indexed)
                AppFilterChip(
                  label: label,
                  selected: _filter == i,
                  onTap: () => setState(() => _filter = i),
                ),
            ],
          ),
          gap,
          Text('الحالات العامة', style: text.headlineMedium),
          gap,
          AppCard(
            child: SizedBox(height: 220, child: AppErrorView(onRetry: () {})),
          ),
          gap,
          AppCard(
            child: SizedBox(height: 220, child: AppOfflineView(onRetry: () {})),
          ),
          gap,
          const AppCard(
            child: SizedBox(
              height: 220,
              child: AppEmptyView(
                title: 'لا توجد إشعارات حاليًا',
                message: 'هنبلغك لما يجيلك جديد',
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            label: 'المنهج',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            label: 'الاختبارات',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'حسابي',
          ),
        ],
      ),
    );
  }
}
