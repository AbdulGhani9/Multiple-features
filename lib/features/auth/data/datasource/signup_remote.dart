import 'package:advanceui/features/auth/data/models/usermodel.dart';
import 'package:dio/dio.dart';

class SignupRemote {
  final Dio dio;
  SignupRemote({required this.dio});

  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        "https://reqres.in/api/register",
        data: {"email": email, "password": password},
      );

      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception("SignUp failed ${e.toString()}");
    }
  }
}
