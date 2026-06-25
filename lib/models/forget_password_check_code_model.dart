class ForgetPasswordCheckCodeModel {
  final String key;
  final String msg;

  ForgetPasswordCheckCodeModel({
    required this.key,
    required this.msg,
  });

  factory ForgetPasswordCheckCodeModel.fromJson(Map<String, dynamic> json) =>
      ForgetPasswordCheckCodeModel(
        key: json["key"] ?? "",
        msg: json["msg"] ?? "",
      );
}
