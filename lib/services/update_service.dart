import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';

class UpdateService {
  static const String _githubApiUrl =
      'https://api.github.com/repos/GDG-Bootcamp-26/mobile-anjorin-budgettracker/releases/latest';

  static Future<Map<String, String>?> checkForUpdate() async {
    try {
      // Get installed app version
      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion = packageInfo.version;

      // Get latest GitHub release
      final response = await http.get(
        Uri.parse(_githubApiUrl),
        headers: {
          'Accept': 'application/vnd.github+json',
        },
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        return null;
      }

      final release = jsonDecode(response.body);

      final latestVersion =
          (release['tag_name'] as String).replaceFirst('v', '');

      // Compare installed and latest versions
      if (_isNewerVersion(latestVersion, currentVersion)) {
        return {
          'currentVersion': currentVersion,
          'latestVersion': latestVersion,
          'downloadUrl': release['html_url'],
        };
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  static bool _isNewerVersion(String latest, String current) {
    final latestParts = latest.split('.').map(int.parse).toList();
    final currentParts = current.split('.').map(int.parse).toList();

    final length = latestParts.length > currentParts.length
        ? latestParts.length
        : currentParts.length;

    for (int i = 0; i < length; i++) {
      final latestNumber =
          i < latestParts.length ? latestParts[i] : 0;

      final currentNumber =
          i < currentParts.length ? currentParts[i] : 0;

      if (latestNumber > currentNumber) return true;
      if (latestNumber < currentNumber) return false;
    }

    return false;
  }
}