import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String lastPlatformKey = "last_platform";

  // حفظ آخر حساب
  static Future<void> saveLastPlatform(String url) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(lastPlatformKey, url);
  }

  // جلب آخر حساب
  static Future<String?> getLastPlatform() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(lastPlatformKey);
  }

  // مسح آخر حساب (في حالة المستخدم عايز يبدأ من جديد)
  static Future<void> clearLastPlatform() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(lastPlatformKey);
  }
}
