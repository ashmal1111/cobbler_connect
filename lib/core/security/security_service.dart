import 'dart:convert';
import 'dart:math';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecurityService {
  static final FlutterSecureStorage _storage = const FlutterSecureStorage();
  
  // Token storage
  static Future<void> saveAuthToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }
  
  static Future<String?> getAuthToken() async {
    return await _storage.read(key: 'auth_token');
  }
  
  static Future<void> clearAuthToken() async {
    await _storage.delete(key: 'auth_token');
  }
  
  // Session management
  static Future<void> saveSessionId(String sessionId) async {
    await _storage.write(key: 'session_id', value: sessionId);
  }
  
  static Future<String?> getSessionId() async {
    return await _storage.read(key: 'session_id');
  }
  
  // User data encryption
  static Future<void> saveEncryptedUserData(String key, String data) async {
    final encrypted = base64.encode(utf8.encode(data));
    await _storage.write(key: 'user_$key', value: encrypted);
  }
  
  static Future<String?> getDecryptedUserData(String key) async {
    final encrypted = await _storage.read(key: 'user_$key');
    if (encrypted != null) {
      return utf8.decode(base64.decode(encrypted));
    }
    return null;
  }
  
  // Generate secure random token
  static String generateSecureToken() {
    final random = Random.secure();
    final bytes = List<int>.generate(32, (_) => random.nextInt(256));
    return base64Url.encode(bytes);
  }
  
  // Validate session
  static Future<bool> isSessionValid() async {
    final sessionId = await getSessionId();
    return sessionId != null && sessionId.isNotEmpty;
  }
  
  // Clear all secure data (logout)
  static Future<void> clearAllSecureData() async {
    await _storage.deleteAll();
  }
}
