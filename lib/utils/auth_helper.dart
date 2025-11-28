import 'package:flutter/material.dart';
import 'auth_storage.dart';

class AuthHelper {
  /// Logout user with confirmation dialog
  static Future<void> logout(BuildContext context, {
    required Widget loginScreen,
    bool showConfirmation = true,
  }) async {
    bool confirmed = true;

    if (showConfirmation) {
      confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Logout'),
            ),
          ],
        ),
      ) ?? false;
    }

    if (confirmed) {
      // Clear auth data
      final authStorage = await AuthStorage.init();
      await authStorage.clearAll();

      // Navigate to login
      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => loginScreen),
          (route) => false,
        );
      }
    }
  }

  /// Check if user is authenticated
  static Future<bool> isAuthenticated() async {
    final authStorage = await AuthStorage.init();
    return authStorage.isLoggedIn();
  }

  /// Get auth token
  static Future<String?> getToken() async {
    final authStorage = await AuthStorage.init();
    return await authStorage.getToken();
  }

  /// Get current user data
  static Future<Map<String, String?>> getCurrentUser() async {
    final authStorage = await AuthStorage.init();
    return authStorage.getUserData();
  }

  /// Refresh user data from API and update storage
  static Future<void> refreshUserData({
    String? name,
    String? phone,
    String? photo,
    String? email,
  }) async {
    final authStorage = await AuthStorage.init();
    await authStorage.updateUserData(
      name: name,
      phone: phone,
      photo: photo,
      email: email,
    );
  }
}
