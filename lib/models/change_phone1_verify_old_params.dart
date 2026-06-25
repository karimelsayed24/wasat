class ChangePhone1VerifyOldParams {
  final String country_code;
  final String phone;

  ChangePhone1VerifyOldParams({
    required this.country_code,
    required this.phone,
  });

  Map<String, dynamic> toJson() => {
    "country_code": country_code,
    "phone": phone,
  };
}
