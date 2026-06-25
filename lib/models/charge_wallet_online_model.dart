class ChargeWalletOnlineModel {
  final String key;
  final String msg;

  ChargeWalletOnlineModel({
    required this.key,
    required this.msg,
  });

  factory ChargeWalletOnlineModel.fromJson(Map<String, dynamic> json) => ChargeWalletOnlineModel(
    key: json["key"],
    msg: json["msg"],
  );
}
