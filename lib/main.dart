import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:library_app/core/db/hive_db.dart';
import 'package:library_app/core/error/error_observer.dart';
import 'package:library_app/features/categories/data/models/category.dart';
import 'package:library_app/features/categories/data/repositories/category_repositoy.dart';
import 'package:library_app/global_providers/navigator_key_provider.dart';
import 'package:library_app/global_providers/scaffold_key.dart';
import 'package:library_app/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveDB().init([
    CategoryAdapter(),
  ]);

  final categoryRepo = CategoryRepository();
  await categoryRepo.ensureDefaultCategory();

  runApp(
    ProviderScope(
      observers: [AppErrorObserver()],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final messengerKey = ref.watch(scaffoldMessengerKeyProvider);

    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: router,
      scaffoldMessengerKey: messengerKey,
    );
  }
}
