import 'auth_user_model.dart';

class GetProfileModel {
  final String key;
  final String msg;
  final AuthUserModel data;

  GetProfileModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory GetProfileModel.fromJson(Map<String, dynamic> json) => GetProfileModel(
    key: json["key"] ?? "",
    msg: json["msg"] ?? "",
    data: AuthUserModel.fromJson(json["data"] ?? {}),
  );
}
