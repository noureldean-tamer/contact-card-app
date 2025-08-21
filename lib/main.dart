// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:veilux_connect/L10n/app_localizations.dart';

import 'core/theme/app_theme.dart';
import 'core/services/storage_service.dart';
import 'core/services/app_settings_service.dart';
import 'core/models/social_platform.dart';
import 'screens/home/home_screen.dart';
import 'screens/qr/qr_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // نحمّل الإعدادات (الثيم + اللغة)
  final settings = AppSettingsService();
  await settings.loadSettings();

  // نحاول نجلب آخر رابط محفوظ (لو موجود)
  final String? lastUrl = await StorageService.getLastPlatform();

  // قفل الاتجاه رأسي مؤقتًا
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(VeiluxApp(initialUrl: lastUrl, settings: settings));
}

/// Simple concrete implementation for a generic platform when we only have a URL.
/// نستخدمه لو لقينا رابط محفوظ سابقاً لأن SocialPlatform هو abstract.
class _SimplePlatform extends SocialPlatform {
  const _SimplePlatform({
    required super.name,
    required super.url,
    required super.icon,
  });

  @override
  void open() {
    // هنا مجرد placeholder؛ فتح الرابط يُدار عبر url_launcher في شاشة الـ QR.
    debugPrint('Open called for: $url');
  }
}

class VeiluxApp extends StatefulWidget {
  final String? initialUrl;
  final AppSettingsService settings;

  const VeiluxApp({super.key, this.initialUrl, required this.settings});

  @override
  State<VeiluxApp> createState() => _VeiluxAppState();
}

class _VeiluxAppState extends State<VeiluxApp> {
  late Locale _locale;
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    // نهيئ الحالة من الـ settings الممرّر
    _locale = widget.settings.locale;
    _themeMode = widget.settings.themeMode;

    // نسمع لأي تغييرات في الإعدادات (language / theme)
    widget.settings.addListener(_onSettingsChanged);
  }

  void _onSettingsChanged() {
    setState(() {
      _locale = widget.settings.locale;
      _themeMode = widget.settings.themeMode;
    });
  }

  @override
  void dispose() {
    widget.settings.removeListener(_onSettingsChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // إذا في رابط محفوظ، نحضّر كائن _SimplePlatform ونعرض شاشة الـ QR مباشرة
    final String? initialUrl = widget.initialUrl;
    final Widget initialScreen = initialUrl == null
        ? const HomeScreen()
        : QRScreen(
            platform: _SimplePlatform(
              name: 'آخر حساب',
              url: initialUrl,
              icon: Icons.link,
            ),
          );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Veilux Connect',
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate, // ملف المولد من gen-l10n
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      localeResolutionCallback: (deviceLocale, supported) {
        if (deviceLocale == null) return const Locale('en');
        for (final l in supported) {
          if (l.languageCode == deviceLocale.languageCode) return deviceLocale;
        }
        return const Locale('en');
      },
      theme: AppTheme.light(_locale),
      darkTheme: AppTheme.dark(_locale),
      themeMode: _themeMode,
      home: initialScreen,
    );
  }
}
