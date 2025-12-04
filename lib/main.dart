import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uas_ecopatrol/screen/add_report_screen.dart';
import 'package:uas_ecopatrol/screen/detail_report_screen.dart';
import 'package:uas_ecopatrol/screen/setings_screen.dart';
import 'models/report_model.dart';
import 'screen/login_screen.dart';
import 'screen/dashboard_screen.dart';
import 'providers/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    const ProviderScope(child: MyApp()),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(authProvider.notifier).checkLoginStatus();

    return MaterialApp(
      title: 'EcoPatrol',
      theme: ThemeData(primarySwatch: Colors.green),
      home: Consumer(
        builder: (context, ref, _) {
          final isLoggedIn = ref.watch(authProvider);
          return isLoggedIn ? const DashboardScreen() : const LoginScreen();
        },
      ),
      // ✅ routes ditempatkan di sini, di MaterialApp
      routes: {
        '/login': (ctx) => const LoginScreen(),
        '/settings': (ctx) => const SettingsScreen(),
        '/add': (ctx) => const AddReportScreen(),
        '/detail': (ctx) => DetailReportScreen(
          report: ModalRoute.of(ctx)!.settings.arguments as ReportModel,
        ),
      },
    );
  }
}