import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/categories/presentation/screens/category_screen.dart';
import '../global_providers/navigator_key_provider.dart';
import '../presentation/widgets/app_scaffold.dart';

final routerProvider = Provider<GoRouter>((ref) {
  
  final navKey = ref.watch(navigatorKeyProvider);

  return GoRouter(
    navigatorKey: navKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'appScaffole',
        builder: (context, state) => const AppScaffold(),
      ),
      GoRoute(
        path: '/categories',
        name: 'categories',
        builder: (context, state) => const CategoryScreen(),
      ),
      // GoRoute(
      //   path: '/settings',
      //   name: 'settings',
      //   builder: (context, state) => const SettingsScreen(),
      // ),
      // GoRoute(
      //   path: '/reader',
      //   name: 'reader',
      //   builder: (context, state) => const PdfReaderScreen(),
      // ),
    ],
  );
});
