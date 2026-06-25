class PayAdditionalInvoiceWalletModel {
  final String key;
  final String msg;

  PayAdditionalInvoiceWalletModel({
    required this.key,
    required this.msg,
  });

  factory PayAdditionalInvoiceWalletModel.fromJson(Map<String, dynamic> json) => PayAdditionalInvoiceWalletModel(
    key: json["key"],
    msg: json["msg"],
  );
}
