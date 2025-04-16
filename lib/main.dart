import 'package:flutter/material.dart';
import 'package:mama_app/config/theme/app_theme.dart';
import 'package:mama_app/routing/router.dart';

void main() {
  runApp(const MamaHealthApp());
}

class MamaHealthApp extends StatelessWidget {
  const MamaHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Mama Health App',
      theme: TAppTheme.lightTheme,
      routerConfig: router(),
    );
  }
}




// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:mama_app/routing/router.dart';
// import 'package:mama_app/routing/routes.dart';
// import 'package:mama_app/ui/onboarding_questionnaire/onboarding_questionnaire_view.dart';
// import 'package:mama_app/ui/welcome_page/welcome_page_view.dart';
//
// final GlobalKey<NavigatorState> _rootNavigatorKey =
// GlobalKey<NavigatorState>(debugLabel: 'root');
// final GlobalKey<NavigatorState> _sectionANavigatorKey =
// GlobalKey<NavigatorState>(debugLabel: 'sectionANav');
//
//
// void main() {
//   runApp(NestedTabNavigationExampleApp());
// }
//
// class NestedTabNavigationExampleApp extends StatelessWidget {
//   NestedTabNavigationExampleApp({super.key});
//
//
//   final GoRouter _router =  GoRouter(
//     navigatorKey: _rootNavigatorKey,
//     initialLocation: Routes.welcome,
//     debugLogDiagnostics: true,
//     // redirect: _redirect,
//     routes: <RouteBase>[
//       GoRoute(
//         path: Routes.welcome,
//         builder: (context, state) => WelcomePageView(),
//       ),
//       GoRoute(
//         path: Routes.login,
//         builder: (context, state) => const Text("Login Screen"),
//       ),
//       GoRoute(
//         path: Routes.onboardingQuestionnaire,
//         builder: (context, state) => OnboardingQuestionnaireView(),
//       ),
//
//       StatefulShellRoute.indexedStack(
//         builder: (BuildContext context, GoRouterState state,
//             StatefulNavigationShell navigationShell) {
//           return ScaffoldWithNavBar(navigationShell: navigationShell);
//         },
//         branches: <StatefulShellBranch>[
//           StatefulShellBranch(
//             navigatorKey: _sectionANavigatorKey,
//             routes: <RouteBase>[
//               GoRoute(
//                 path: Routes.dashboardPage,
//                 builder: (BuildContext context, GoRouterState state) =>
//                     DashboardPage(),
//               ),
//             ],
//           ),
//           StatefulShellBranch(
//             routes: <RouteBase>[
//               GoRoute(
//                 path: Routes.toolsPage,
//                 builder: (BuildContext context, GoRouterState state) =>
//                     ToolsPage(),
//               ),
//             ],
//           ),
//           StatefulShellBranch(
//             routes: <RouteBase>[
//               GoRoute(
//                 path: Routes.articlesPage,
//                 builder: ( context,  state) =>
//                     ArticlesPage(),
//               ),
//             ],
//           ),
//           StatefulShellBranch(
//             routes: <RouteBase>[
//               GoRoute(
//                 path: Routes.chatPage,
//                 builder: ( context,  state) =>
//                     ChatPage(),
//               ),
//             ],
//           ),
//         ],
//       ),
//     ],
//   );
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp.router(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       routerConfig: _router,
//     );
//   }
// }
