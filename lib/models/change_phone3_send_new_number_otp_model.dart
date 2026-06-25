class ChangePhone3SendNewNumberOTPModel {
  final String key;
  final String msg;

  ChangePhone3SendNewNumberOTPModel({
    required this.key,
    required this.msg,
  });

  factory ChangePhone3SendNewNumberOTPModel.fromJson(Map<String, dynamic> json) => ChangePhone3SendNewNumberOTPModel(
    key: json["key"],
    msg: json["msg"],
  );
}
