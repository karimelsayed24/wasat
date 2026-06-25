class ListInquiriesModel {
  final String key;
  final String msg;

  ListInquiriesModel({
    required this.key,
    required this.msg,
  });

  factory ListInquiriesModel.fromJson(Map<String, dynamic> json) => ListInquiriesModel(
    key: json["key"],
    msg: json["msg"],
  );
}
