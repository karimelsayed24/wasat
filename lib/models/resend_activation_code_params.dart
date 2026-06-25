class ResendActivationCodeParams {
  final String country_code;
  final String phone;

  ResendActivationCodeParams({
    required this.country_code,
    required this.phone,
  });

  Map<String, dynamic> toJson() => {
    "country_code": country_code,
    "phone": phone,
  };
}
