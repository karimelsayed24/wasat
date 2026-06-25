class ForgetPasswordResetModel {
  final String key;
  final String msg;

  ForgetPasswordResetModel({
    required this.key,
    required this.msg,
  });

  factory ForgetPasswordResetModel.fromJson(Map<String, dynamic> json) =>
      ForgetPasswordResetModel(
        key: json["key"] ?? "",
        msg: json["msg"] ?? "",
      );
}
