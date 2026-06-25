class PayBookingOnlineMyFatoorahParams {
  final String payment_method;

  PayBookingOnlineMyFatoorahParams({
    required this.payment_method,
  });

  Map<String, dynamic> toJson() => {
    "payment_method": payment_method,
  };
}
