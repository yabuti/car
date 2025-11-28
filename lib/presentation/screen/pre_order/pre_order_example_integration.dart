// EXAMPLE: How to integrate Pre-Order feature into your app
// This file shows the integration points - DO NOT import this file directly

// ============================================
// 1. DEPENDENCY INJECTION SETUP
// ============================================
// Add to lib/dependency_injection.dart or your DI setup file:

/*
import 'logic/cubit/pre_order/pre_order_cubit.dart';
import 'logic/repository/pre_order_repository.dart';

void setupDependencies() {
  // Create repository
  final preOrderRepository = PreOrderRepository(
    baseUrl: 'https://your-api-url.com', // Replace with your API URL
  );

  // Register repository (if using GetIt)
  GetIt.instance.registerLazySingleton(() => preOrderRepository);
  
  // Register cubit factory
  GetIt.instance.registerFactory(() => PreOrderCubit(preOrderRepository));
}
*/

// ============================================
// 2. NAVIGATION SETUP
// ============================================
// Add to your routes file:

/*
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../presentation/screen/pre_order/pre_order_cars_screen.dart';
import '../logic/cubit/pre_order/pre_order_cubit.dart';

class Routes {
  static const String preOrderCars = '/pre-order-cars';
  
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case preOrderCars:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => PreOrderCubit(
              GetIt.instance<PreOrderRepository>(),
            ),
            child: const PreOrderCarsScreen(),
          ),
        );
      // ... other routes
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
*/

// ============================================
// 3. ADD TO MORE/MENU SCREEN
// ============================================
// Add this menu item to your More screen or main menu:

/*
import 'package:flutter/material.dart';

class MoreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        // ... other menu items
        
        // Pre-Order Cars Menu Item
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFE9D634).withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.car_rental,
                color: Color(0xFFE9D634),
              ),
            ),
            title: const Text(
              'Pre-Order Cars',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Browse and pre-order upcoming vehicles'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.pushNamed(context, Routes.preOrderCars);
            },
          ),
        ),
        
        // ... other menu items
      ],
    );
  }
}
*/

// ============================================
// 4. DIRECT NAVIGATION EXAMPLE
// ============================================
// Navigate from anywhere in your app:

/*
// Simple navigation
Navigator.pushNamed(context, Routes.preOrderCars);

// Or with MaterialPageRoute directly
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => BlocProvider(
      create: (context) => PreOrderCubit(
        PreOrderRepository(baseUrl: 'YOUR_API_URL'),
      ),
      child: const PreOrderCarsScreen(),
    ),
  ),
);
*/

// ============================================
// 5. MOCK DATA FOR TESTING (Optional)
// ============================================
// If you want to test without a backend, modify the repository:

/*
// In lib/logic/repository/pre_order_repository.dart
Future<List<PreOrderCarModel>> getPreOrderCars({...}) async {
  // Comment out the real API call and use mock data:
  await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
  
  return [
    PreOrderCarModel(
      id: 1,
      name: 'Toyota Camry 2024',
      model: 'Sedan',
      year: 2024,
      mileage: 0,
      condition: 'New',
      price: 35000,
      image: 'https://example.com/camry.jpg',
      description: 'Brand new Toyota Camry',
      isAvailable: true,
    ),
    PreOrderCarModel(
      id: 2,
      name: 'Honda CR-V 2024',
      model: 'SUV',
      year: 2024,
      mileage: 0,
      condition: 'New',
      price: 38000,
      image: 'https://example.com/crv.jpg',
      description: 'Brand new Honda CR-V',
      isAvailable: true,
    ),
    // Add more mock cars...
  ];
}

Future<void> submitPreOrder(PreOrderRequestModel request) async {
  await Future.delayed(const Duration(seconds: 1));
  // Mock success - no exception thrown
  print('Mock pre-order submitted: ${request.toJson()}');
}
*/

// ============================================
// 6. PUBSPEC.YAML DEPENDENCIES
// ============================================
// Ensure these dependencies are in your pubspec.yaml:

/*
dependencies:
  flutter:
    sdk: flutter
  flutter_bloc: ^8.1.3
  http: ^1.1.0
  get_it: ^7.6.0  # If using GetIt for DI
*/

// ============================================
// FEATURES INCLUDED
// ============================================
// ✓ Car listing with filters (Model, Year, Condition, Mileage)
// ✓ Search functionality
// ✓ Infinite scroll pagination
// ✓ Pull-to-refresh
// ✓ Filter bottom sheet with active filter indicator
// ✓ Pre-order form with validation
// ✓ Date picker for delivery date
// ✓ Loading and error states
// ✓ Success/error messages
// ✓ Responsive UI

// ============================================
// API ENDPOINTS NEEDED
// ============================================
// GET  /api/pre-order-cars?page=1&model=Sedan&year=2024&condition=New&min_mileage=0&max_mileage=50000
// POST /api/pre-orders
//      Body: { car_id, user_name, user_phone, preferred_delivery_date, notes }
