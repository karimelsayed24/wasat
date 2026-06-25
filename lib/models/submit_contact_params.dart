class SubmitContactParams {
  final String name;
  final String country_code;
  final String phone;
  final String message;

  SubmitContactParams({
    required this.name,
    required this.country_code,
    required this.phone,
    required this.message,
  });

  Map<String, dynamic> toJson() => {
    "name": name,
    "country_code": country_code,
    "phone": phone,
    "message": message,
  };
}
