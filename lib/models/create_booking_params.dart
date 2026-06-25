class CreateBookingParams {
  final int ad_id;
  final String date;
  final String time;
  final String notes;

  CreateBookingParams({
    required this.ad_id,
    required this.date,
    required this.time,
    required this.notes,
  });

  Map<String, dynamic> toJson() => {
    "ad_id": ad_id,
    "date": date,
    "time": time,
    "notes": notes,
  };
}
