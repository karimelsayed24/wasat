class PayAdditionalInvoiceWalletParams {
  final String payment_method;

  PayAdditionalInvoiceWalletParams({
    required this.payment_method,
  });

  Map<String, dynamic> toJson() => {
    "payment_method": payment_method,
  };
}
