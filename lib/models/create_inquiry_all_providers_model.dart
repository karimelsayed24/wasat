class CreateInquiryAllProvidersModel {
  final String key;
  final String msg;

  CreateInquiryAllProvidersModel({
    required this.key,
    required this.msg,
  });

  factory CreateInquiryAllProvidersModel.fromJson(Map<String, dynamic> json) => CreateInquiryAllProvidersModel(
    key: json["key"],
    msg: json["msg"],
  );
}
