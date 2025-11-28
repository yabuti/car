import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthStorage {
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyToken = 'auth_token';
  static const String _keyUserId = 'user_id';
  static const String _keyUserName = 'user_name';
  static const String _keyUserPhone = 'user_phone';
  static const String _keyUserPhoto = 'user_photo';
  static const String _keyUserEmail = 'user_email';

  final SharedPreferences _prefs;
  final FlutterSecureStorage _secureStorage;

  AuthStorage(this._prefs, this._secureStorage);

  // Initialize
  static Future<AuthStorage> init() async {
    final prefs = await SharedPreferences.getInstance();
    const secureStorage = FlutterSecureStorage();
    return AuthStorage(prefs, secureStorage);
  }

  // Save login data
  Future<void> saveLoginData({
    required String token,
    required String userId,
    required String userName,
    required String userPhone,
    String? userPhoto,
    String? userEmail,
  }) async {
    await _prefs.setBool(_keyIsLoggedIn, true);
    await _secureStorage.write(key: _keyToken, value: token);
    await _prefs.setString(_keyUserId, userId);
    await _prefs.setString(_keyUserName, userName);
    await _prefs.setString(_keyUserPhone, userPhone);
    if (userPhoto != null && userPhoto.isNotEmpty) {
      await _prefs.setString(_keyUserPhoto, userPhoto);
    }
    if (userEmail != null && userEmail.isNotEmpty) {
      await _prefs.setString(_keyUserEmail, userEmail);
    }
  }

  // Check if logged in
  bool isLoggedIn() {
    return _prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  // Get token
  Future<String?> getToken() async {
    return await _secureStorage.read(key: _keyToken);
  }

  // Get user data
  String? getUserId() => _prefs.getString(_keyUserId);
  String? getUserName() => _prefs.getString(_keyUserName);
  String? getUserPhone() => _prefs.getString(_keyUserPhone);
  String? getUserPhoto() => _prefs.getString(_keyUserPhoto);
  String? getUserEmail() => _prefs.getString(_keyUserEmail);

  // Update user photo
  Future<void> updateUserPhoto(String photo) async {
    await _prefs.setString(_keyUserPhoto, photo);
  }

  // Update user name
  Future<void> updateUserName(String name) async {
    await _prefs.setString(_keyUserName, name);
  }

  // Update user data
  Future<void> updateUserData({
    String? name,
    String? phone,
    String? photo,
    String? email,
  }) async {
    if (name != null) await _prefs.setString(_keyUserName, name);
    if (phone != null) await _prefs.setString(_keyUserPhone, phone);
    if (photo != null) await _prefs.setString(_keyUserPhoto, photo);
    if (email != null) await _prefs.setString(_keyUserEmail, email);
  }

  // Clear all data (logout)
  Future<void> clearAll() async {
    await _prefs.clear();
    await _secureStorage.deleteAll();
  }

  // Get all user data as map
  Map<String, String?> getUserData() {
    return {
      'id': getUserId(),
      'name': getUserName(),
      'phone': getUserPhone(),
      'photo': getUserPhoto(),
      'email': getUserEmail(),
    };
  }
}
