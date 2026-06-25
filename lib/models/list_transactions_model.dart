class ListTransactionsModel {
  final String key;
  final String msg;

  ListTransactionsModel({
    required this.key,
    required this.msg,
  });

  factory ListTransactionsModel.fromJson(Map<String, dynamic> json) => ListTransactionsModel(
    key: json["key"],
    msg: json["msg"],
  );
}
