class GetWalletModel {
  final String key;
  final String msg;

  GetWalletModel({
    required this.key,
    required this.msg,
  });

  factory GetWalletModel.fromJson(Map<String, dynamic> json) => GetWalletModel(
    key: json["key"],
    msg: json["msg"],
  );
}
