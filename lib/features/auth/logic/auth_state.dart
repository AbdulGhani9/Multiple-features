import 'package:advanceui/features/auth/data/models/usermodel.dart';

abstract class AuthState {}

class AuthInitial extends AuthState{}

class AuthLoading extends AuthState{}

class AuthSuccess extends AuthState{
  final UserModel userModel;
  AuthSuccess({required this.userModel});
}

class AuthFailure extends AuthState{
  final String error;
  AuthFailure({required this.error});
}