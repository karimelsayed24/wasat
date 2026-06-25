import 'auth_user_model.dart';

class ActivateAccountModel {
  final String key;
  final String msg;
  final AuthUserModel data;

  ActivateAccountModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ActivateAccountModel.fromJson(Map<String, dynamic> json) =>
      ActivateAccountModel(
        key: json["key"] ?? "",
        msg: json["msg"] ?? "",
        data: AuthUserModel.fromJson(json["data"] ?? {}),
      );
}
