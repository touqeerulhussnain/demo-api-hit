// ignore_for_file: non_constant_identifier_names

// import 'package:flutter_dotenv/flutter_dotenv.dart';
import '/core/utils/dprint.dart';

class AppConstants {
  AppConstants._internal() {
    _baseUrl = "https://api.example.com/";
  }

  static final AppConstants instance = AppConstants._internal();
  factory AppConstants() => instance;
  static late String? _baseUrl;
  static String get baseUrl => _baseUrl!;
  static String appName = "App name";
  static String appNameCapatilize = "Abc ";
  static String appDescription = "Create asthetic videos";
}
