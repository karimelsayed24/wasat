import 'auth_user_model.dart';

class LoginModel {
  final String key;
  final String msg;
  final AuthUserModel data;

  LoginModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    key: json["key"] ?? "",
    msg: json["msg"] ?? "",
    data: AuthUserModel.fromJson(json["data"] ?? {}),
  );
}
