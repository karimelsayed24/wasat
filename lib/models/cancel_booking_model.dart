class CancelBookingModel {
  final String key;
  final String msg;

  CancelBookingModel({
    required this.key,
    required this.msg,
  });

  factory CancelBookingModel.fromJson(Map<String, dynamic> json) => CancelBookingModel(
    key: json["key"],
    msg: json["msg"],
  );
}
