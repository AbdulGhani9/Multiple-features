class UserModel{
  final String token;
  UserModel({required this.token});

  factory UserModel.fromJson(Map<String,dynamic> map){
    return UserModel(token: map['token'] ?? '');
  }
}