import 'package:advanceui/features/auth/data/datasource/login_remote.dart';
import 'package:advanceui/features/auth/data/datasource/signup_remote.dart';
import 'package:advanceui/features/auth/data/models/usermodel.dart';

class AuthRepo {
  LoginRemote loginRemote;
  SignupRemote signupRemote;
  AuthRepo({required this.loginRemote, required this.signupRemote});

  Future<UserModel> login({required String email, required String password})async{
    return await loginRemote.login(email, password);
  }

  Future<UserModel>signUpUser({required String name,required String email, required String password})async{
    return await signupRemote.signUp(name: name, email: email, password: password);
  }
}