import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// خدمة التحقق من التحديثات المتاحة للتطبيق
class UpdateService {
  // رابط ملف version.json على GitHub
  // سيتم تحديثه بعد إنشاء المستودع
  static const String versionUrl =
      'https://raw.githubusercontent.com/YOUR_USERNAME/YOUR_REPO/main/version.json';

  /// التحقق من وجود تحديث متاح
  /// يُرجع Map يحتوي على معلومات التحديث إذا كان متاحاً، null إذا لم يكن
  static Future<Map<String, dynamic>?> checkForUpdate() async {
    try {
      // الحصول على معلومات التطبيق الحالي
      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion = packageInfo.version;
      final currentBuildNumber = int.parse(packageInfo.buildNumber);

      // جلب معلومات الإصدار من الخادم
      final response = await http.get(Uri.parse(versionUrl));

      if (response.statusCode == 200) {
        final versionInfo = json.decode(utf8.decode(response.bodyBytes));
        final latestVersion = versionInfo['version'] as String;
        final latestBuildNumber = versionInfo['buildNumber'] as int;

        // مقارنة أرقام البناء (أكثر دقة من مقارنة النسخ)
        if (latestBuildNumber > currentBuildNumber) {
          return {
            'hasUpdate': true,
            'currentVersion': currentVersion,
            'latestVersion': latestVersion,
            'downloadUrl': versionInfo['downloadUrl'],
            'releaseNotes': versionInfo['releaseNotes'],
          };
        }
      }

      return null;
    } catch (e) {
      print('خطأ في التحقق من التحديثات: $e');
      return null;
    }
  }

  /// فتح رابط التنزيل في المتصفح
  static Future<void> downloadUpdate(String downloadUrl) async {
    try {
      final uri = Uri.parse(downloadUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      print('خطأ في فتح رابط التنزيل: $e');
    }
  }

  /// الحصول على معلومات الإصدار الحالي
  static Future<String> getCurrentVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    return '${packageInfo.version} (${packageInfo.buildNumber})';
  }
}
