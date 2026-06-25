class CreateInquiryNearestModel {
  final String key;
  final String msg;

  CreateInquiryNearestModel({
    required this.key,
    required this.msg,
  });

  factory CreateInquiryNearestModel.fromJson(Map<String, dynamic> json) => CreateInquiryNearestModel(
    key: json["key"],
    msg: json["msg"],
  );
}
