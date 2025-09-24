import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  SecureStorage._();

  // Singleton instance
  static final SecureStorage _instance = SecureStorage._();

  // Factory constructor to return the same instance every time
  factory SecureStorage() => _instance;

  final _storage = const FlutterSecureStorage(
    // iOptions: IOSOptions.defaultOptions,
    // aOptions: AndroidOptions.defaultOptions,
  );

  Future<void> saveUserApiKey(String apiKey) async {
    await _storage.write(key: "api_key", value: apiKey);
  }

  Future<String?> getUserApiKey() async {
    String? value = await _storage.read(key: "api_key");

    return value;
  }
}

final localStorageProvider = Provider<SecureStorage>((ref) => SecureStorage());
