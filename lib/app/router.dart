import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/widgets/pm_nav_bar.dart';
import '../features/backup/backup_screen.dart';
import '../features/camera/camera_screen.dart';
import '../features/collection_details/collection_details_screen.dart';
import '../features/collections/my_collections_screen.dart';
import '../features/create/start_stamp.dart';
import '../features/create_collection/create_collection_screen.dart';
import '../features/editor/editor_screen.dart';
import '../features/explore/explore_screen.dart';
import '../features/home/home_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/photo_review/photo_review_screen.dart';
import '../features/photo_selection/photo_selection_screen.dart';
import '../features/premium/premium_screen.dart';
import '../features/save_stamp/save_stamp_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/stamp_details/stamp_details_screen.dart';
import '../features/stamp_format/stamp_format_screen.dart';
import '../features/splash/splash_screen.dart';
import '../features/template_preview/template_preview_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = createRouter();
  ref.onDispose(router.dispose);
  return router;
});

GoRouter createRouter({String initial = '/splash'}) {
  final root = GlobalKey<NavigatorState>();

  GoRoute screen(String path, Widget Function(GoRouterState) build) =>
      GoRoute(path: path, builder: (_, state) => build(state));

  StatefulShellBranch branch(List<RouteBase> routes) => StatefulShellBranch(routes: routes);

  return GoRouter(
    navigatorKey: root,
    initialLocation: initial,
    routes: [
      screen('/splash', (_) => const SplashScreen()),
      screen('/onboarding', (_) => const OnboardingScreen()),
      screen('/templates/:id', (s) => TemplatePreviewScreen(s.pathParameters['id']!)),
      screen('/create/photo', (_) => const PhotoSelectionScreen()),
      screen('/create/camera', (s) => CameraScreen(retake: s.uri.queryParameters.containsKey('retake'))),
      screen('/create/review', (_) => const PhotoReviewScreen()),
      screen('/create/format', (_) => const StampFormatScreen()),
      screen('/create/editor', (_) => const EditorScreen()),
      screen('/create/save', (_) => const SaveStampScreen()),
      // Before the shell, whose "/collections/:id" would match it too.
      screen('/collections/new', (_) => const CreateCollectionScreen()),
      screen('/backup', (_) => const BackupScreen()),
      screen('/premium', (_) => const PremiumScreen()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => _TabShell(shell),
        branches: [
          branch([screen('/home', (_) => const HomeScreen())]),
          branch([screen('/explore', (_) => const ExploreScreen())]),
          branch([
            screen('/collections', (_) => const MyCollectionsScreen()),
            screen('/collections/:id', (s) {
              final id = s.pathParameters['id']!;
              return CollectionDetailsScreen(id == 'unsorted' ? null : id);
            }),
            screen('/stamps/:id', (s) => StampDetailsScreen(s.pathParameters['id']!)),
          ]),
          branch([screen('/settings', (_) => const SettingsScreen())]),
        ],
      ),
    ],
  );
}

/// The tabs. Each keeps its own pages and scroll position.
class _TabShell extends ConsumerWidget {
  const _TabShell(this.shell);

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) => PopScope(
        // Back on another tab's first page goes to Home before leaving the app.
        canPop: shell.currentIndex == 0,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) shell.goBranch(0);
        },
        child: Scaffold(
          extendBody: true,
          resizeToAvoidBottomInset: false,
          // A tab's own navigator reports "nothing to go back to", which would
          // make Android close the app instead of asking the PopScope above.
          body: NotificationListener<NavigationNotification>(
            onNotification: (n) => !n.canHandlePop && shell.currentIndex != 0,
            child: shell,
          ),
          bottomNavigationBar: PmNavBar(
            current: PmTab.values[shell.currentIndex],
            // Tapping the current tab returns to its first page.
            onTab: (tab) => shell.goBranch(tab.index, initialLocation: tab.index == shell.currentIndex),
            onCreate: () async {
              if (await mayStartStamp(context, ref) && context.mounted) unawaited(context.push('/create/photo'));
            },
          ),
        ),
      );
}
