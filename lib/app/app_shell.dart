import 'package:cat_diary/app/routes.dart';
import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/app/theme/app_spacing.dart';
import 'package:cat_diary/shared/widgets/app_bottom_nav.dart';
import 'package:cat_diary/features/records/presentation/quick_record_sheet.dart';
import 'package:cat_diary/shared/providers/selected_date_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class AppShell extends ConsumerWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
    required this.location,
  });

  final StatefulNavigationShell navigationShell;
  final String location;

  static const Set<String> _rootLocations = <String>{
    AppRoutes.home,
    AppRoutes.records,
    AppRoutes.trends,
    AppRoutes.profile,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.catColors;
    final isRootTab = _rootLocations.contains(location);
    final selectedDay = ref.watch(selectedDateProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseOverlay = isDark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;
    final overlayStyle = baseOverlay.copyWith(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: colors.surface,
      systemNavigationBarDividerColor: colors.border,
      systemNavigationBarIconBrightness: isDark
          ? Brightness.light
          : Brightness.dark,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: colors.background,
        body: navigationShell,
        floatingActionButton: isRootTab
            ? FloatingActionButton(
                onPressed: () =>
                    showQuickRecordSheet(context, day: selectedDay),
                tooltip: '添加记录',
                backgroundColor: colors.primary,
                foregroundColor: Colors.white,
                elevation: 3,
                highlightElevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.fab),
                ),
                child: const Icon(Icons.add_rounded, size: 30),
              )
            : null,
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        bottomNavigationBar: isRootTab
            ? AppBottomNav(
                currentIndex: navigationShell.currentIndex,
                onTap: (index) => navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                ),
              )
            : null,
      ),
    );
  }
}
