import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'utils/auth_storage.dart';
import 'presentation/screen/authentication/login_screen.dart';
import 'presentation/screen/main_screen/main_screen.dart';
import 'logic/bloc/login/login_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final authStorage = await AuthStorage.init();
  
  runApp(MyApp(authStorage: authStorage));
}

class MyApp extends StatelessWidget {
  final AuthStorage authStorage;

  const MyApp({Key? key, required this.authStorage}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        primaryColor: const Color(0xFFE9D634),
      ),
      home: authStorage.isLoggedIn() 
          ? const MainScreen() 
          : BlocProvider(
              create: (context) => LoginBloc(
                baseUrl: 'https://blackdiamondcar.com/api',
              ),
              child: const LoginScreen(),
            ),
    );
  }
}
