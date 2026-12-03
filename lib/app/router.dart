import 'package:cat_diary/app/app_shell.dart';
import 'package:cat_diary/app/routes.dart';
import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/features/cats/presentation/cat_profile_edit_page.dart';
import 'package:cat_diary/features/dashboard/presentation/dashboard_page.dart';
import 'package:cat_diary/features/feeding/presentation/food_catalog_page.dart';
import 'package:cat_diary/features/medical/presentation/medical_records_page.dart';
import 'package:cat_diary/features/medication/presentation/medication_catalog_page.dart';
import 'package:cat_diary/features/records/presentation/record_entry_page.dart';
import 'package:cat_diary/features/records/presentation/records_page.dart';
import 'package:cat_diary/features/reminders/presentation/reminders_page.dart';
import 'package:cat_diary/features/settings/presentation/about_page.dart';
import 'package:cat_diary/features/settings/presentation/data_backup_page.dart';
import 'package:cat_diary/features/settings/presentation/profile_page.dart';
import 'package:cat_diary/features/trends/presentation/trends_page.dart';
import 'package:cat_diary/shared/widgets/app_buttons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppRoutes.home,
  routes: <RouteBase>[
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppShell(
          navigationShell: navigationShell,
          // StatefulShellRoute 的 matchedLocation 只到分支根（/profile），
          // uri 才包含当前子路由（/profile/cat）。
          location: state.uri.path,
        );
      },
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: AppRoutes.home,
              name: AppRouteNames.home,
              builder: (context, state) => const DashboardPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: AppRoutes.records,
              name: AppRouteNames.records,
              builder: (context, state) => const RecordsPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: AppRoutes.trends,
              name: AppRouteNames.trends,
              builder: (context, state) => const TrendsPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: <RouteBase>[
            GoRoute(
              path: AppRoutes.profile,
              name: AppRouteNames.profile,
              builder: (context, state) => const ProfilePage(),
              routes: <RouteBase>[
                GoRoute(
                  path: 'cat',
                  name: AppRouteNames.catProfile,
                  builder: (context, state) => const CatProfileEditPage(),
                ),
                GoRoute(
                  path: 'food',
                  name: AppRouteNames.foodCatalog,
                  builder: (context, state) => const FoodCatalogPage(),
                ),
                GoRoute(
                  path: 'medications',
                  name: AppRouteNames.medicationCatalog,
                  builder: (context, state) => const MedicationCatalogPage(),
                ),
                GoRoute(
                  path: 'medical',
                  name: AppRouteNames.medicalRecords,
                  builder: (context, state) => const MedicalRecordsPage(),
                ),
                GoRoute(
                  path: 'reminders',
                  name: AppRouteNames.reminders,
                  builder: (context, state) => const RemindersPage(),
                ),
                GoRoute(
                  path: 'backup',
                  name: AppRouteNames.backup,
                  builder: (context, state) => const DataBackupPage(),
                ),
                GoRoute(
                  path: 'about',
                  name: AppRouteNames.about,
                  builder: (context, state) => const AboutPage(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.recordEntry,
      name: AppRouteNames.recordEntry,
      builder: (context, state) {
        final query = state.uri.queryParameters;
        return RecordEntryPage(
          typeName: query['type'],
          recordId: int.tryParse(query['id'] ?? ''),
          day: DateTime.tryParse(query['day'] ?? '') ?? DateTime.now(),
        );
      },
    ),
  ],
  errorBuilder: (context, state) =>
      _RouteErrorPage(message: state.error?.toString()),
);

class _RouteErrorPage extends StatelessWidget {
  const _RouteErrorPage({this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Text('🐾', style: TextStyle(fontSize: 46)),
                const SizedBox(height: 14),
                Text('页面走丢了', style: textTheme.headlineSmall),
                const SizedBox(height: 6),
                Text(
                  '这条路径暂时不存在。',
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall,
                ),
                const SizedBox(height: 20),
                AppButton(
                  label: '回到首页',
                  onPressed: () => context.go(AppRoutes.home),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
