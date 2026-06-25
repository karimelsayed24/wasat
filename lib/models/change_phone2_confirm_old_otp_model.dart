import 'auth_user_model.dart';

class ChangePhone2ConfirmOldOTPModel {
  final String key;
  final String msg;
  final AuthUserModel data;

  ChangePhone2ConfirmOldOTPModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ChangePhone2ConfirmOldOTPModel.fromJson(Map<String, dynamic> json) =>
      ChangePhone2ConfirmOldOTPModel(
        key: json["key"] ?? "",
        msg: json["msg"] ?? "",
        data: AuthUserModel.fromJson(json["data"] ?? {}),
      );
}
