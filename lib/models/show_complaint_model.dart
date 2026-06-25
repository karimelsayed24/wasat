class ShowComplaintModel {
  final String key;
  final String msg;

  ShowComplaintModel({
    required this.key,
    required this.msg,
  });

  factory ShowComplaintModel.fromJson(Map<String, dynamic> json) => ShowComplaintModel(
    key: json["key"],
    msg: json["msg"],
  );
}
