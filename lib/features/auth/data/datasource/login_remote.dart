import 'package:advanceui/features/auth/data/models/usermodel.dart';
import 'package:dio/dio.dart';

class LoginRemote {
  final Dio dio;
  LoginRemote(this.dio);

  Future<UserModel> login(String email, String password)async{
    try {
      final response = await dio.post('https://reqres.in/api/login', data: {
        'email':email,
        'password':password,

      });

      return UserModel.fromJson(response.data);
      
    } catch (e) {
        throw Exception("Login failed: ${e.toString()}");
      
    }
  } 
}