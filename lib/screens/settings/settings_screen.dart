import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _theme = 'system'; // 'system' | 'light' | 'dark'
  String _lang = 'en'; // 'en' | 'ar'
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _theme = prefs.getString('theme') ?? 'system';
      _lang = prefs.getString('lang') ?? 'en';
      _loading = false;
    });
  }

  Future<void> _saveTheme(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', value);
    if (!mounted) return; // ✅ added
    setState(() => _theme = value);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم الحفظ — أعد تشغيل التطبيق لتطبيق التغيير')),
    );
  }

  Future<void> _saveLang(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang', value);
    if (!mounted) return; // ✅ added
    setState(() => _lang = value);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم الحفظ — أعد تشغيل التطبيق لتطبيق التغيير')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000B57),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'الإعدادات',
          style: TextStyle(color: Color(0xFFF4CD30), fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Color(0xFFF4CD30)),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Card(
                    color: Colors.white10,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: const Text('المظهر'),
                      subtitle: Text(
                        _theme == 'system'
                            ? 'حسب النظام'
                            : _theme == 'light'
                                ? 'فاتح'
                                : 'غامق',
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: DropdownButton<String>(
                        value: _theme,
                        dropdownColor: const Color(0xFF000B57),
                        items: const [
                          DropdownMenuItem(value: 'system', child: Text('حسب النظام')),
                          DropdownMenuItem(value: 'light', child: Text('فاتح')),
                          DropdownMenuItem(value: 'dark', child: Text('غامق')),
                        ],
                        onChanged: (val) {
                          if (val != null) _saveTheme(val);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    color: Colors.white10,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: const Text('اللغة'),
                      subtitle: Text(
                        _lang == 'ar' ? 'العربية' : 'English',
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: DropdownButton<String>(
                        value: _lang,
                        dropdownColor: const Color(0xFF000B57),
                        items: const [
                          DropdownMenuItem(value: 'en', child: Text('English')),
                          DropdownMenuItem(value: 'ar', child: Text('العربية')),
                        ],
                        onChanged: (val) {
                          if (val != null) _saveLang(val);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF4CD30),
                      foregroundColor: const Color(0xFF000B57),
                    ),
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.remove('last_platform');
                      if (!mounted) return; // ✅ added
                      // ignore: use_build_context_synchronously
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('تم مسح آخر منصة محفوظة')),
                      );
                    },
                    icon: const Icon(Icons.delete),
                    label: const Text('مسح آخر منصة محفوظة'),
                  ),
                ],
              ),
            ),
    );
  }
}
