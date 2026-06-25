class PayAdditionalInvoiceOnlineParams {
  final String payment_method;

  PayAdditionalInvoiceOnlineParams({
    required this.payment_method,
  });

  Map<String, dynamic> toJson() => {
    "payment_method": payment_method,
  };
}
