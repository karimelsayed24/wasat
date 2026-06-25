class PayBookingWalletModel {
  final String key;
  final String msg;

  PayBookingWalletModel({
    required this.key,
    required this.msg,
  });

  factory PayBookingWalletModel.fromJson(Map<String, dynamic> json) => PayBookingWalletModel(
    key: json["key"],
    msg: json["msg"],
  );
}
