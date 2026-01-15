import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rayenglish/core/constants/constants.dart';
import 'package:rayenglish/core/router_settings.dart';
import 'package:rayenglish/core/theme/app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: Constants.supabaseUrl,
    anonKey: Constants.supabaseAnonKey,
  );
  runApp(
    ProviderScope(
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final routerConfig = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'Ray English Education',
      debugShowCheckedModeBanner: false,
      routerConfig: routerConfig,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'NataSans',
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          primary: AppTheme.primaryColor,
        ),
      ),
    );
  }
}
