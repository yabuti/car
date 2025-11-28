import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/delivery/delivery_cubit.dart';
import '../../../logic/repository/delivery_repository.dart';
import 'delivery_request_screen.dart';

/// Ready-to-use Delivery Request Menu Item
/// 
/// Usage: Add this widget to your more_screen.dart menu list
/// 
/// Example:
/// ```dart
/// ListView(
///   children: [
///     // ... other menu items ...
///     DeliveryMenuItem(apiBaseUrl: 'https://yourdomain.com/api'),
///     // ... more menu items ...
///   ],
/// )
/// ```
class DeliveryMenuItem extends StatelessWidget {
  final String apiBaseUrl;
  final String? authToken;
  final bool showSubtitle;
  final VoidCallback? onTapOverride;

  const DeliveryMenuItem({
    Key? key,
    required this.apiBaseUrl,
    this.authToken,
    this.showSubtitle = true,
    this.onTapOverride,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset(
        'assets/images/delivery.png',
        width: 24,
        height: 24,
        errorBuilder: (context, error, stackTrace) {
          // Fallback to icon if image not found
          return const Icon(Icons.local_shipping, size: 24);
        },
      ),
      title: const Text(
        'Delivery Request',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: showSubtitle
          ? const Text(
              'Request delivery service',
              style: TextStyle(fontSize: 14),
            )
          : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTapOverride ?? () => _navigateToDeliveryRequest(context),
    );
  }

  void _navigateToDeliveryRequest(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => DeliveryCubit(
            repository: DeliveryRepository(
              baseUrl: apiBaseUrl,
              authToken: authToken,
            ),
          ),
          child: const DeliveryRequestScreen(),
        ),
      ),
    );
  }
}

/// Card-style Delivery Menu Item
/// 
/// Usage: For a more prominent card-style menu item
/// 
/// Example:
/// ```dart
/// Column(
///   children: [
///     DeliveryCard(apiBaseUrl: 'https://yourdomain.com/api'),
///   ],
/// )
/// ```
class DeliveryCard extends StatelessWidget {
  final String apiBaseUrl;
  final String? authToken;

  const DeliveryCard({
    Key? key,
    required this.apiBaseUrl,
    this.authToken,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () => _navigateToDeliveryRequest(context),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.asset(
                  'assets/images/delivery.png',
                  width: 32,
                  height: 32,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.local_shipping,
                      size: 32,
                      color: Theme.of(context).primaryColor,
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Delivery Request',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Request delivery service for your items',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToDeliveryRequest(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => DeliveryCubit(
            repository: DeliveryRepository(
              baseUrl: apiBaseUrl,
              authToken: authToken,
            ),
          ),
          child: const DeliveryRequestScreen(),
        ),
      ),
    );
  }
}

/// Compact Delivery Menu Item (no subtitle)
class DeliveryMenuItemCompact extends StatelessWidget {
  final String apiBaseUrl;
  final String? authToken;

  const DeliveryMenuItemCompact({
    Key? key,
    required this.apiBaseUrl,
    this.authToken,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DeliveryMenuItem(
      apiBaseUrl: apiBaseUrl,
      authToken: authToken,
      showSubtitle: false,
    );
  }
}
