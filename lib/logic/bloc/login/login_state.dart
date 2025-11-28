import 'package:equatable/equatable.dart';

abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {
  const LoginInitial();
}

class LoginLoading extends LoginState {
  const LoginLoading();
}

class LoginSuccess extends LoginState {
  final String token;
  final String userId;
  final String userName;
  final String userPhone;
  final String? userPhoto;
  final String? userEmail;

  const LoginSuccess({
    required this.token,
    required this.userId,
    required this.userName,
    required this.userPhone,
    this.userPhoto,
    this.userEmail,
  });

  @override
  List<Object?> get props => [token, userId, userName, userPhone, userPhoto, userEmail];
}

class LoginFailure extends LoginState {
  final String error;

  const LoginFailure(this.error);

  @override
  List<Object> get props => [error];
}
