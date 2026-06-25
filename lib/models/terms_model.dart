class TermsModel {
  final String key;
  final String msg;

  TermsModel({
    required this.key,
    required this.msg,
  });

  factory TermsModel.fromJson(Map<String, dynamic> json) => TermsModel(
    key: json["key"],
    msg: json["msg"],
  );
}
