import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class Configurations {
  static List<Map<String, String>> credentials = [
    {'userid': 'vit1@vit.edu', 'password': 'Vit@1234'},
    {'userid': '1321a@viit.ac.in', 'password': 'Vit@1321a'}
  ];

  static List<List<dynamic>> attendance = [
    ["02-02-2026", 1],
    ["09-02-2026", 0],
    ["16-02-2026", 1],
    ["23-02-2026", 1],
    ["01-03-2026", 0],
    ["02-02-2026", 1],
    ["09-02-2026", 0],
    ["16-02-2026", 1],
    ["23-02-2026", 1],
    ["01-03-2026", 0],
    ["02-02-2026", 1],
    ["09-02-2026", 0],
    ["16-02-2026", 1],
    ["23-02-2026", 1],
    ["01-03-2026", 0],
    ["02-02-2026", 1],
    ["09-02-2026", 0],
    ["16-02-2026", 1],
    ["23-02-2026", 1],
    ["01-03-2026", 0],
  ];

  // Save credentials to shared preferences
  static Future<void> saveCredentials() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final credentialsJson = jsonEncode(credentials);
      await prefs.setString('credentials', credentialsJson);
      print('Credentials saved successfully');
    } catch (e) {
      print('Error saving credentials: $e');
    }
  }

  // Load credentials from shared preferences
  static Future<void> loadCredentials() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final credentialsJson = prefs.getString('credentials');
      if (credentialsJson != null) {
        final List<dynamic> decoded = jsonDecode(credentialsJson);
        credentials = decoded
            .map((e) => Map<String, String>.from(e))
            .toList();
        print('Credentials loaded successfully');
      } else {
        print('No saved credentials found, using defaults');
      }
    } catch (e) {
      print('Error loading credentials: $e');
    }
  }

  // Save attendance to shared preferences
  static Future<void> saveAttendance() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final attendanceJson = jsonEncode(attendance);
      await prefs.setString('attendance', attendanceJson);
      print('Attendance saved successfully');
    } catch (e) {
      print('Error saving attendance: $e');
    }
  }

  // Load attendance from shared preferences
  static Future<void> loadAttendance() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final attendanceJson = prefs.getString('attendance');
      if (attendanceJson != null) {
        final List<dynamic> decoded = jsonDecode(attendanceJson);
        attendance = decoded
            .map((e) => List<dynamic>.from(e))
            .toList();
        print('Attendance loaded successfully');
      } else {
        print('No saved attendance found, using defaults');
      }
    } catch (e) {
      print('Error loading attendance: $e');
    }
  }
}
