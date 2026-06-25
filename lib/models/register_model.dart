import 'auth_user_model.dart';

class RegisterModel {
  final String key;
  final String msg;
  final AuthUserModel data;

  RegisterModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
    key: json["key"] ?? "",
    msg: json["msg"] ?? "",
    data: AuthUserModel.fromJson(json["data"] ?? {}),
  );
}
