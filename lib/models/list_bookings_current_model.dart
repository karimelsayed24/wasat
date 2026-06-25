class ListBookingsCurrentModel {
  final String key;
  final String msg;
  final Map<String, dynamic> data;

  ListBookingsCurrentModel({
    required this.key,
    required this.msg,
    required this.data,
  });

  factory ListBookingsCurrentModel.fromJson(Map<String, dynamic> json) => ListBookingsCurrentModel(
    key: json["key"],
    msg: json["msg"],
    data: json["data"],
  );
}
