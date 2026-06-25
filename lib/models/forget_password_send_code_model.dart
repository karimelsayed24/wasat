import 'auth_user_model.dart';

class ForgetPasswordSendCodeModel {
  final String key;
  final String msg;
  final AuthUserModel data;

  ForgetPasswordSendCodeModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ForgetPasswordSendCodeModel.fromJson(Map<String, dynamic> json) =>
      ForgetPasswordSendCodeModel(
        key: json["key"] ?? "",
        msg: json["msg"] ?? "",
        data: AuthUserModel.fromJson(json["data"] ?? {}),
      );
}
