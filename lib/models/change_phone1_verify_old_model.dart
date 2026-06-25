import 'auth_user_model.dart';

class ChangePhone1VerifyOldModel {
  final String key;
  final String msg;
  final AuthUserModel data;

  ChangePhone1VerifyOldModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ChangePhone1VerifyOldModel.fromJson(Map<String, dynamic> json) =>
      ChangePhone1VerifyOldModel(
        key: json["key"] ?? "",
        msg: json["msg"] ?? "",
        data: AuthUserModel.fromJson(json["data"] ?? {}),
      );
}
