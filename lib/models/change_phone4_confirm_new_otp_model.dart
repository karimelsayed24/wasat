import 'auth_user_model.dart';

class ChangePhone4ConfirmNewOTPModel {
  final String key;
  final String msg;
  final AuthUserModel data;

  ChangePhone4ConfirmNewOTPModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ChangePhone4ConfirmNewOTPModel.fromJson(Map<String, dynamic> json) =>
      ChangePhone4ConfirmNewOTPModel(
        key: json["key"] ?? "",
        msg: json["msg"] ?? "",
        data: AuthUserModel.fromJson(json["data"] ?? {}),
      );
}
