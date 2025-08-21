import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:veilux_connect/core/services/app_settings_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<AppSettingsService>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("الإعدادات")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // اختيار الثيم
            ListTile(
              title: const Text("المظهر"),
              trailing: DropdownButton<String>(
                value: settings.themeMode == ThemeMode.dark
                    ? 'dark'
                    : settings.themeMode == ThemeMode.light
                        ? 'light'
                        : 'system',
                items: const [
                  DropdownMenuItem(value: 'system', child: Text("حسب النظام")),
                  DropdownMenuItem(value: 'light', child: Text("فاتح")),
                  DropdownMenuItem(value: 'dark', child: Text("غامق")),
                ],
                onChanged: (val) {
                  if (val != null) settings.setTheme(val);
                },
              ),
            ),

            // اختيار اللغة
            ListTile(
              title: const Text("اللغة"),
              trailing: DropdownButton<String>(
                value: settings.locale.languageCode,
                items: const [
                  DropdownMenuItem(value: 'en', child: Text("English")),
                  DropdownMenuItem(value: 'ar', child: Text("العربية")),
                ],
                onChanged: (val) {
                  if (val != null) settings.setLanguage(val);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
