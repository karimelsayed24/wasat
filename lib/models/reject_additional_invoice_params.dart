class RejectAdditionalInvoiceParams {
  final String reason;

  RejectAdditionalInvoiceParams({
    required this.reason,
  });

  Map<String, dynamic> toJson() => {
    "reason": reason,
  };
}
