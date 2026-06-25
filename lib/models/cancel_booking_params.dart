class CancelBookingParams {
  final String reason;

  CancelBookingParams({
    required this.reason,
  });

  Map<String, dynamic> toJson() => {
    "reason": reason,
  };
}
