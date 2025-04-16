import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mama_app/data/services/shared_preference_service.dart';
import 'package:mama_app/routing/routes.dart';
import 'package:mama_app/ui/articles/articles_page.dart';
import 'package:mama_app/ui/authentication/authentication_page.dart';
import 'package:mama_app/ui/chat/chat_page.dart';
import 'package:mama_app/ui/dashboard/dashboard_page.dart';
import 'package:mama_app/ui/main_navigation/main_navigation.dart' show MainNavigation;
import 'package:mama_app/ui/onboarding_questionnaire/onboarding_questionnaire_view.dart';
import 'package:mama_app/ui/tools/tools_page.dart';
import 'package:mama_app/ui/welcome_page/welcome_page_view.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey =
GlobalKey<NavigatorState>(debugLabel: 'root');
final GlobalKey<NavigatorState> _dashboardNavigatorKey =
GlobalKey<NavigatorState>(debugLabel: 'dashboard');

final GlobalKey<NavigatorState> _metricsNavigatorKey =
GlobalKey<NavigatorState>(debugLabel: 'metrics');

final GlobalKey<NavigatorState> _articlesNavigatorKey =
GlobalKey<NavigatorState>(debugLabel: 'articles');

final GlobalKey<NavigatorState> _toolsNavigatorKey =
GlobalKey<NavigatorState>(debugLabel: 'tools');

GoRouter router() => GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: Routes.welcome,
  debugLogDiagnostics: true,
  redirect: _redirect,
  routes: <RouteBase>[
    GoRoute(
      path: Routes.welcome,
      builder: (context, state) => WelcomePageView(),
    ),
    GoRoute(
      path: Routes.login,
      builder: (context, state) => AuthenticationPage(),
    ),
    GoRoute(
      path: Routes.onboardingQuestionnaire,
      builder: (context, state) => OnboardingQuestionnaireView(),
    ),

    StatefulShellRoute.indexedStack(
      builder: (BuildContext context, GoRouterState state,
          StatefulNavigationShell navigationShell) {
        return MainNavigation(navigationShell: navigationShell);
      },
      branches: <StatefulShellBranch>[
        StatefulShellBranch(
          navigatorKey: _dashboardNavigatorKey,
          routes: <RouteBase>[
            GoRoute(
              path: Routes.dashboardPage,
              builder: (BuildContext context, GoRouterState state) =>
                  DashboardPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _metricsNavigatorKey,
          routes: <RouteBase>[
            GoRoute(
              path: Routes.toolsPage,
              builder: (BuildContext context, GoRouterState state) =>
                  ToolsPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _articlesNavigatorKey,
          routes: <RouteBase>[
            GoRoute(
              path: Routes.articlesPage,
              builder: ( context,  state) =>
                  ArticlesPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _toolsNavigatorKey,
          routes: <RouteBase>[
            GoRoute(
              path: Routes.chatPage,
              builder: ( context,  state) =>
                  ChatPage(),
            ),
          ],
        ),
      ],
    ),
  ],
);

Future<String?> _redirect(BuildContext context, GoRouterState state) async {
  // Don't redirect if already going to welcome or questionnaire pages
  if (state.path == Routes.welcome ||
      state.path == Routes.onboardingQuestionnaire ||
      state.path == Routes.login) {
    return null;
  }

  final hasSeenWelcome = await SharedPreferenceService.hasSeenWelcome();
  if (!hasSeenWelcome) {
    return Routes.welcome;
  }

  final hasCompletedQuestionnaire = await SharedPreferenceService.hasCompletedQuestionnaire();
  final hasSkippedQuestionnaire = await SharedPreferenceService.hasSkippedQuestionnaire();

  if (!hasCompletedQuestionnaire && !hasSkippedQuestionnaire) {
    return Routes.onboardingQuestionnaire;
  }

  // No redirection needed
  return null;
}
