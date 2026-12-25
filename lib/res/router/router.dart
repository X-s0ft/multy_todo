import 'package:go_router/go_router.dart';

import '../screens/all_screens.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
    GoRoute(
      path: '/MainScreen',
      name: 'mainscreen',
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      path: '/AddListScreen',
      name: 'addlist',
      builder: (context, state) => const AddListScreen(),
    ),
  ],
);
