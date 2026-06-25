class PayAdditionalInvoiceOnlineModel {
  final String key;
  final String msg;

  PayAdditionalInvoiceOnlineModel({
    required this.key,
    required this.msg,
  });

  factory PayAdditionalInvoiceOnlineModel.fromJson(Map<String, dynamic> json) => PayAdditionalInvoiceOnlineModel(
    key: json["key"],
    msg: json["msg"],
  );
}
