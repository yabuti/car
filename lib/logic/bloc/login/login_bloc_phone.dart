import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'login_event_phone.dart';
import 'login_state_phone.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final String baseUrl;
  final http.Client client;

  LoginBloc({
    required this.baseUrl,
    http.Client? client,
  })  : client = client ?? http.Client(),
        super(const LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<LoginReset>(_onLoginReset);
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(const LoginLoading());

    try {
      final response = await client.post(
        Uri.parse('$baseUrl/api/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode({
          'phone': event.phone, // Changed from email
          'password': event.password,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);
        
        // Extract user data from response
        final user = data['user'] ?? data['data']?['user'] ?? {};
        final token = data['token'] ?? data['access_token'] ?? '';

        if (token.isEmpty) {
          emit(const LoginFailure('Invalid response from server'));
          return;
        }

        emit(LoginSuccess(
          token: token,
          userId: (user['id'] ?? user['user_id'] ?? '').toString(),
          userName: user['name'] ?? user['username'] ?? 'User',
          userPhone: user['phone'] ?? event.phone,
          userPhoto: user['photo'] ?? user['avatar'] ?? user['image'],
          userEmail: user['email'],
        ));
      } else {
        final errorData = json.decode(response.body);
        final errorMessage = errorData['message'] ?? 
                           errorData['error'] ?? 
                           'Login failed. Please check your credentials.';
        emit(LoginFailure(errorMessage));
      }
    } catch (e) {
      emit(LoginFailure('Network error: ${e.toString()}'));
    }
  }

  void _onLoginReset(LoginReset event, Emitter<LoginState> emit) {
    emit(const LoginInitial());
  }
}
