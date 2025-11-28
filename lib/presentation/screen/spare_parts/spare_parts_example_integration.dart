// EXAMPLE: How to integrate Spare Parts into your app
// This file shows example code - adapt it to your app structure

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/spare_parts/spare_parts_cubit.dart';
import '../../../logic/repository/spare_parts_repository.dart';
import 'spare_parts_screen.dart';

// ============================================
// EXAMPLE 1: Add to your main navigation menu
// ============================================
class ExampleNavigationMenu extends StatelessWidget {
  const ExampleNavigationMenu({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          // ... your other menu items ...
          
          ListTile(
            leading: const Icon(Icons.build_circle),
            title: const Text('Spare Parts'),
            onTap: () {
              Navigator.pop(context); // Close drawer
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BlocProvider(
                    create: (context) => SparePartsCubit(
                      repository: SparePartsRepository(
                        baseUrl: 'YOUR_API_URL/api', // Replace with your API URL
                      ),
                    ),
                    child: const SparePartsScreen(),
                  ),
                ),
              );
            },
          ),
          
          // ... your other menu items ...
        ],
      ),
    );
  }
}

// ============================================
// EXAMPLE 2: Add as a tab in bottom navigation
// ============================================
class ExampleMainScreen extends StatefulWidget {
  const ExampleMainScreen({Key? key}) : super(key: key);

  @override
  State<ExampleMainScreen> createState() => _ExampleMainScreenState();
}

class _ExampleMainScreenState extends State<ExampleMainScreen> {
  int _currentIndex = 0;
  
  late final List<Widget> _screens;
  
  @override
  void initState() {
    super.initState();
    _screens = [
      // Your home screen
      const Center(child: Text('Home')),
      
      // Your search screen
      const Center(child: Text('Search')),
      
      // Spare Parts screen
      BlocProvider(
        create: (context) => SparePartsCubit(
          repository: SparePartsRepository(
            baseUrl: 'YOUR_API_URL/api', // Replace with your API URL
          ),
        ),
        child: const SparePartsScreen(),
      ),
      
      // Your profile screen
      const Center(child: Text('Profile')),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build_circle),
            label: 'Spare Parts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ============================================
// EXAMPLE 3: Add to your dependency injection
// ============================================
class DependencyInjectionExample {
  // Add this to your dependency injection setup
  static SparePartsRepository? _sparePartsRepository;
  static SparePartsCubit? _sparePartsCubit;
  
  static SparePartsRepository get sparePartsRepository {
    _sparePartsRepository ??= SparePartsRepository(
      baseUrl: 'YOUR_API_URL/api', // Replace with your API URL
    );
    return _sparePartsRepository!;
  }
  
  static SparePartsCubit get sparePartsCubit {
    _sparePartsCubit ??= SparePartsCubit(
      repository: sparePartsRepository,
    );
    return _sparePartsCubit!;
  }
  
  static void dispose() {
    _sparePartsCubit?.close();
    _sparePartsCubit = null;
    _sparePartsRepository = null;
  }
}

// ============================================
// EXAMPLE 4: Using with named routes
// ============================================
class RouteExample {
  static const String spareParts = '/spare-parts';
  
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case spareParts:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => SparePartsCubit(
              repository: SparePartsRepository(
                baseUrl: 'YOUR_API_URL/api',
              ),
            ),
            child: const SparePartsScreen(),
          ),
        );
      
      // ... your other routes ...
      
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}

// ============================================
// EXAMPLE 5: Quick access button on home screen
// ============================================
class ExampleHomeScreen extends StatelessWidget {
  const ExampleHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ... your other home screen content ...
            
            Card(
              child: ListTile(
                leading: const Icon(Icons.build_circle, size: 40),
                title: const Text('Browse Spare Parts'),
                subtitle: const Text('Find parts for your vehicle'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BlocProvider(
                        create: (context) => SparePartsCubit(
                          repository: SparePartsRepository(
                            baseUrl: 'YOUR_API_URL/api',
                          ),
                        ),
                        child: const SparePartsScreen(),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // ... more content ...
          ],
        ),
      ),
    );
  }
}
