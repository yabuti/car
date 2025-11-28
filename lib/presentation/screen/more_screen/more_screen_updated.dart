import 'package:flutter/material.dart';
// Add these imports for the new features
import '../spare_parts/spare_parts_menu_item.dart';
import '../delivery/delivery_menu_item.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('More'),
      ),
      body: ListView(
        children: [
          // Profile Section (customize with your actual user data)
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  child: Icon(Icons.person, size: 30),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'User Name',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text('user@example.com'),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          
          // Manage Car
          ListTile(
            leading: const Icon(Icons.directions_car),
            title: const Text('Manage Car'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to manage car
              // Navigator.pushNamed(context, '/manage-car');
            },
          ),
          
          // ⭐ SPARE PARTS - NEW FEATURE
          SparePartsMenuItem(
            apiBaseUrl: 'https://blackdiamondcar.com/api',
          ),
          
          // ⭐ DELIVERY REQUEST - NEW FEATURE
          DeliveryMenuItem(
            apiBaseUrl: 'https://blackdiamondcar.com/api',
            authToken: null, // Pass user token if logged in
          ),
          
          // Wishlist
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Wishlist'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to wishlist
              // Navigator.pushNamed(context, '/wishlist');
            },
          ),
          
          // Purchase History
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('Purchase History'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to purchase history
              // Navigator.pushNamed(context, '/purchase-history');
            },
          ),
          
          const Divider(),
          
          // Settings
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to settings
              // Navigator.pushNamed(context, '/settings');
            },
          ),
          
          // Logout
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              // Handle logout
            },
          ),
        ],
      ),
    );
  }
}
