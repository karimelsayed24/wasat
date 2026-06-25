class PayBookingOnlineMyFatoorahModel {
  final String key;
  final String msg;

  PayBookingOnlineMyFatoorahModel({
    required this.key,
    required this.msg,
  });

  factory PayBookingOnlineMyFatoorahModel.fromJson(Map<String, dynamic> json) => PayBookingOnlineMyFatoorahModel(
    key: json["key"],
    msg: json["msg"],
  );
}
