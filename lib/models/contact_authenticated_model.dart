class ContactAuthenticatedModel {
  final String key;
  final String msg;

  ContactAuthenticatedModel({
    required this.key,
    required this.msg,
  });

  factory ContactAuthenticatedModel.fromJson(Map<String, dynamic> json) => ContactAuthenticatedModel(
    key: json["key"],
    msg: json["msg"],
  );
}
