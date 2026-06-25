class AcceptAdditionalInvoiceModel {
  final String key;
  final String msg;

  AcceptAdditionalInvoiceModel({
    required this.key,
    required this.msg,
  });

  factory AcceptAdditionalInvoiceModel.fromJson(Map<String, dynamic> json) => AcceptAdditionalInvoiceModel(
    key: json["key"],
    msg: json["msg"],
  );
}
