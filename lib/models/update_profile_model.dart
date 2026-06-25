import 'auth_user_model.dart';

class UpdateProfileModel {
  final String key;
  final String msg;
  final AuthUserModel data;

  UpdateProfileModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory UpdateProfileModel.fromJson(Map<String, dynamic> json) =>
      UpdateProfileModel(
        key: json["key"] ?? "",
        msg: json["msg"] ?? "",
        data: AuthUserModel.fromJson(json["data"] ?? {}),
      );
}
