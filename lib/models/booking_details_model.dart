class BookingDetailsModel {
  final String key;
  final String msg;

  BookingDetailsModel({
    required this.key,
    required this.msg,
  });

  factory BookingDetailsModel.fromJson(Map<String, dynamic> json) => BookingDetailsModel(
    key: json["key"],
    msg: json["msg"],
  );
}
