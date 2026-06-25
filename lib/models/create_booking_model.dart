class CreateBookingModel {
  final String key;
  final String msg;
  final Map<String, dynamic> data;

  CreateBookingModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory CreateBookingModel.fromJson(Map<String, dynamic> json) => CreateBookingModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
