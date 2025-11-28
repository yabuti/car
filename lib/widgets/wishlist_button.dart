import 'package:flutter/material.dart';
import '../utils/wishlist_storage.dart';

class WishlistButton extends StatefulWidget {
  final int carId;
  final double size;
  final Color? activeColor;
  final Color? inactiveColor;

  const WishlistButton({
    Key? key,
    required this.carId,
    this.size = 24,
    this.activeColor,
    this.inactiveColor,
  }) : super(key: key);

  @override
  State<WishlistButton> createState() => _WishlistButtonState();
}

class _WishlistButtonState extends State<WishlistButton> {
  bool _isInWishlist = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _checkWishlistStatus();
  }

  Future<void> _checkWishlistStatus() async {
    final wishlistStorage = await WishlistStorage.init();
    if (mounted) {
      setState(() {
        _isInWishlist = wishlistStorage.isInWishlist(widget.carId);
      });
    }
  }

  Future<void> _toggleWishlist() async {
    if (_isLoading) return;

    setState(() => _isLoading = true);

    try {
      final wishlistStorage = await WishlistStorage.init();
      final isAdded = await wishlistStorage.toggleWishlist(widget.carId);

      if (mounted) {
        setState(() {
          _isInWishlist = isAdded;
          _isLoading = false;
        });

        // Show feedback
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isAdded ? 'Added to wishlist' : 'Removed from wishlist',
            ),
            duration: const Duration(seconds: 1),
            backgroundColor: isAdded ? Colors.green : Colors.grey,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleWishlist,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: _isLoading
            ? SizedBox(
                width: widget.size,
                height: widget.size,
                child: const CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(
                _isInWishlist ? Icons.favorite : Icons.favorite_border,
                size: widget.size,
                color: _isInWishlist
                    ? (widget.activeColor ?? Colors.red)
                    : (widget.inactiveColor ?? Colors.grey),
              ),
      ),
    );
  }
}
