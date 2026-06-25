class CreateComplaintModel {
  final String key;
  final String msg;

  CreateComplaintModel({
    required this.key,
    required this.msg,
  });

  factory CreateComplaintModel.fromJson(Map<String, dynamic> json) => CreateComplaintModel(
    key: json["key"],
    msg: json["msg"],
  );
}
