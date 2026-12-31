import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'config/env.dart';
import 'l10n/app_language.dart';
import 'l10n/app_strings.dart';
import 'providers/dashboard_provider.dart';
import 'providers/profile_provider.dart';
import 'screens/auth_gate.dart';
import 'services/local_notification_service.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/meta_credit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!Env.isConfigured) {
    runApp(const _ConfigMissingApp());
    return;
  }

  // Language saved on the phone (or the phone's language the first time).
  final language = await LanguageProvider.load();

  // Android notifications (optional: the app works if this fails).
  await LocalNotificationService.instance.init();

  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabaseAnonKey, // anon / publishable key (never the secret key)
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: language),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
      ],
      child: const SemSaverApp(),
    ),
  );
}

class SemSaverApp extends StatelessWidget {
  const SemSaverApp({super.key});

  @override
  Widget build(BuildContext context) {
    final language = context.watch<LanguageProvider>();
    return MaterialApp(
      title: 'SemSaver',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      // English + Bahasa Melayu. Material widgets (date picker, buttons)
      // follow the same language through the Global*Localizations.
      locale: language.locale,
      supportedLocales: [for (final l in AppLanguage.values) l.locale],
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // "Powered by META" under every screen.
      builder: (context, child) => MetaCreditFrame(child: child ?? const SizedBox.shrink()),
      home: const AuthGate(),
    );
  }
}

/// Shown instead of crashing when the app was started without the
/// Supabase settings (see docs/SUPABASE_SETUP.md).
class _ConfigMissingApp extends StatelessWidget {
  const _ConfigMissingApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.settings_outlined, size: 40, color: AppColors.green700),
                SizedBox(height: 16),
                Text(
                  'Supabase is not configured',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.ink),
                ),
                SizedBox(height: 10),
                Text(
                  'Create env.json from env.example.json, then run the app with:\n\n'
                  'flutter run --dart-define-from-file=env.json\n\n'
                  'In VS Code, use the "SemSaver" launch configuration.',
                  style: TextStyle(fontSize: 14, color: AppColors.gray700, height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
