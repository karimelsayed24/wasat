class RejectAdditionalInvoiceModel {
  final String key;
  final String msg;

  RejectAdditionalInvoiceModel({
    required this.key,
    required this.msg,
  });

  factory RejectAdditionalInvoiceModel.fromJson(Map<String, dynamic> json) => RejectAdditionalInvoiceModel(
    key: json["key"],
    msg: json["msg"],
  );
}
