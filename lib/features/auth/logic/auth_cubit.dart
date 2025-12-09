import 'dart:developer';

import 'package:advanceui/features/auth/data/repository/auth_repo.dart';
import 'package:advanceui/features/auth/logic/auth_state.dart';
import 'package:bloc/bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;
  AuthCubit({required this.authRepo}) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await authRepo.login(email: email, password: password);
      emit(AuthSuccess(userModel: user));
    } catch (e) {
      emit(AuthFailure(error: "Error in auth cubit ${e.toString()}"));
      log("error ${e.toString()}");
    }
  }



  Future<void> signUp(String name, String email, String password) async {
    emit(AuthLoading());
    try {
      final user = await authRepo.signUpUser(
        name: name,
        email: email,
        password: password,
      );
      emit(AuthSuccess(userModel: user));
    } catch (e) {
      emit(AuthFailure(error: "Error in auth cubit ${e.toString()}"));
      log("error ${e.toString()}");

    }
  }
}
