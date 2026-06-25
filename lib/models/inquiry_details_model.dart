class InquiryDetailsModel {
  final String key;
  final String msg;

  InquiryDetailsModel({
    required this.key,
    required this.msg,
  });

  factory InquiryDetailsModel.fromJson(Map<String, dynamic> json) => InquiryDetailsModel(
    key: json["key"],
    msg: json["msg"],
  );
}
