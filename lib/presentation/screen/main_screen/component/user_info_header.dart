import 'package:flutter/material.dart';
import '../../../../utils/auth_storage.dart';

class UserInfoHeader extends StatefulWidget {
  const UserInfoHeader({Key? key}) : super(key: key);

  @override
  State<UserInfoHeader> createState() => _UserInfoHeaderState();
}

class _UserInfoHeaderState extends State<UserInfoHeader> {
  String? userName;
  String? userPhoto;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  Future<void> _loadUserInfo() async {
    try {
      final authStorage = await AuthStorage.init();
      if (mounted) {
        setState(() {
          userName = authStorage.getUserName() ?? 'Guest';
          userPhoto = authStorage.getUserPhoto();
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          userName = 'Guest';
          isLoading = false;
        });
      }
    }
  }

  // Call this method to refresh user info
  Future<void> refresh() async {
    setState(() => isLoading = true);
    await _loadUserInfo();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }

    return Row(
      children: [
        // User Photo
        CircleAvatar(
          radius: 20,
          backgroundColor: Colors.grey[300],
          backgroundImage: userPhoto != null && userPhoto!.isNotEmpty
              ? NetworkImage(userPhoto!)
              : null,
          child: userPhoto == null || userPhoto!.isEmpty
              ? const Icon(Icons.person, size: 24, color: Colors.grey)
              : null,
        ),
        const SizedBox(width: 12),
        
        // User Name
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Welcome back,',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),
              Text(
                userName ?? 'Guest',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
