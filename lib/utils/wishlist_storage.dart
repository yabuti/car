import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class WishlistStorage {
  static const String _keyWishlist = 'wishlist_cars';

  final SharedPreferences _prefs;

  WishlistStorage(this._prefs);

  static Future<WishlistStorage> init() async {
    final prefs = await SharedPreferences.getInstance();
    return WishlistStorage(prefs);
  }

  // Get all wishlist car IDs
  List<int> getWishlistIds() {
    final String? wishlistJson = _prefs.getString(_keyWishlist);
    if (wishlistJson == null) return [];
    
    try {
      final List<dynamic> decoded = json.decode(wishlistJson);
      return decoded.map((e) => e as int).toList();
    } catch (e) {
      return [];
    }
  }

  // Check if car is in wishlist
  bool isInWishlist(int carId) {
    final wishlist = getWishlistIds();
    return wishlist.contains(carId);
  }

  // Add car to wishlist
  Future<bool> addToWishlist(int carId) async {
    final wishlist = getWishlistIds();
    if (!wishlist.contains(carId)) {
      wishlist.add(carId);
      await _prefs.setString(_keyWishlist, json.encode(wishlist));
      return true;
    }
    return false;
  }

  // Remove car from wishlist
  Future<bool> removeFromWishlist(int carId) async {
    final wishlist = getWishlistIds();
    if (wishlist.contains(carId)) {
      wishlist.remove(carId);
      await _prefs.setString(_keyWishlist, json.encode(wishlist));
      return true;
    }
    return false;
  }

  // Toggle wishlist status
  Future<bool> toggleWishlist(int carId) async {
    if (isInWishlist(carId)) {
      await removeFromWishlist(carId);
      return false; // Removed
    } else {
      await addToWishlist(carId);
      return true; // Added
    }
  }

  // Clear all wishlist
  Future<void> clearWishlist() async {
    await _prefs.remove(_keyWishlist);
  }

  // Get wishlist count
  int getWishlistCount() {
    return getWishlistIds().length;
  }
}
