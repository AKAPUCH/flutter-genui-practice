import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'app_routes.dart';

class AppRouter {
  AppRouter({
    required GlobalKey<NavigatorState> navigatorKey,
    bool debugLogDiagnostics = false,
  }) {
    _goRouter = _routes(navigatorKey, debugLogDiagnostics);
  }
  late final GoRouter _goRouter;
  GoRouter get routes => _goRouter;
  String get currentPath => _goRouter.routeInformationProvider.value.uri.path;
  bool get isHomeRoute => currentPath == const HomeRoute().location;

  GoRouter _routes(
    GlobalKey<NavigatorState> navigatorKey,
    bool debugLogDiagnostics,
  ) {
    return GoRouter(
      navigatorKey: navigatorKey,
      routes: $appRoutes,
      debugLogDiagnostics: debugLogDiagnostics,
      initialLocation: const HomeRoute().location, // 기본 경로 설정
      observers: [GoRouterObserver()],
    );
  }
}

class GoRouterObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    debugPrint('새 화면으로 이동: ${route.settings.name}');
    super.didPush(route, previousRoute);
  }
}
